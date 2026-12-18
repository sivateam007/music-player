import re

src = r'D:\music player\project 1\_work\src\com\example\musicplayer\AlbumActivity.java'
dst = r'D:\music player\project 1\_work\src\com\example\musicplayer\AlbumOverlay.java'

s = open(src, encoding='utf-8').read()

# rename
s = s.replace('AlbumActivity', 'AlbumOverlay')

# class declaration + static fields
s = s.replace(
"""public final class AlbumOverlay extends Activity {
""",
"""public final class AlbumOverlay extends android.app.Dialog {

    private static Activity trackedActivity;
    private static AlbumOverlay openDialog;

    private FrameLayout rootView;
""")

# imports
s = s.replace("import android.app.Activity;\n", "import android.app.Activity;\nimport android.app.Application;\n")
s = s.replace("import android.graphics.drawable.GradientDrawable;\n",
              "import android.graphics.drawable.ColorDrawable;\nimport android.graphics.drawable.GradientDrawable;\n")

# constructor + static helpers inserted before lifecycle section
s = s.replace(
"""    // ---------------------------------------------------------------- lifecycle

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Window window = getWindow();
        window.setStatusBarColor(BG);
        window.setNavigationBarColor(BG);
        buildUi();
        loadLibrary();
    }
""",
"""    // ---------------------------------------------------------------- static entry

    public AlbumOverlay(Activity activity) {
        super(activity);
    }

    public static void install(Application app) {
        if (app == null) {
            return;
        }
        try {
            app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                @Override
                public void onActivityCreated(Activity activity, Bundle state) {
                }

                @Override
                public void onActivityStarted(Activity activity) {
                }

                @Override
                public void onActivityResumed(Activity activity) {
                    trackedActivity = activity;
                }

                @Override
                public void onActivityPaused(Activity activity) {
                }

                @Override
                public void onActivityStopped(Activity activity) {
                }

                @Override
                public void onActivitySaveInstanceState(Activity activity, Bundle state) {
                }

                @Override
                public void onActivityDestroyed(Activity activity) {
                    if (trackedActivity == activity) {
                        trackedActivity = null;
                    }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    public static void open() {
        Activity activity = trackedActivity;
        if (activity == null || activity.isFinishing()) {
            return;
        }
        if (openDialog != null && openDialog.isShowing()) {
            return;
        }
        try {
            AlbumOverlay dialog = new AlbumOverlay(activity);
            openDialog = dialog;
            dialog.show();
        } catch (Throwable ignored) {
        }
    }

    private void ui(Runnable action) {
        Activity activity = getOwnerActivity();
        if (activity != null) {
            activity.runOnUiThread(action);
        } else if (rootView != null) {
            rootView.post(action);
        } else {
            action.run();
        }
    }

    // ---------------------------------------------------------------- lifecycle

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        requestWindowFeature(Window.FEATURE_NO_TITLE);
        setCanceledOnTouchOutside(false);
        buildUi();
        loadLibrary();
    }

    @Override
    protected void onStart() {
        super.onStart();
        Window window = getWindow();
        if (window != null) {
            window.setBackgroundDrawable(new ColorDrawable(BG));
            window.setStatusBarColor(BG);
            window.setNavigationBarColor(BG);
            window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        }
    }
""")

# onResume -> remove (Dialog has no onResume); refresh happens inside screens
s = s.replace(
"""    @Override
    protected void onResume() {
        super.onResume();
        readBookmarks();
        if (mode == MODE_BOOKMARKS) {
            showBookmarks();
        }
    }

""", "")

# onDestroy -> onStop
s = s.replace(
"""    @Override
    protected void onDestroy() {
        super.onDestroy();
        pool.shutdownNow();
    }
""",
"""    @Override
    protected void onStop() {
        super.onStop();
        if (openDialog == this) {
            openDialog = null;
        }
        pool.shutdownNow();
    }
""")

# setContentView -> keep a handle on the root
s = s.replace(
"""        setContentView(root);
    }
""",
"""        rootView = root;
        setContentView(root, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
    }
""")

# runOnUiThread -> ui
s = s.replace('runOnUiThread(new Runnable()', 'ui(new Runnable()')

# refresh bookmarks whenever the bookmark tab is shown
s = s.replace(
"""    private void showBookmarks() {
        mode = MODE_BOOKMARKS;
        currentAlbum = null;
""",
"""    private void showBookmarks() {
        mode = MODE_BOOKMARKS;
        currentAlbum = null;
        readBookmarks();
""")

# ---- Dialog is not a Context: route context calls through getContext() ----
s = re.sub(r'new ([A-Za-z0-9_.]+)\(this\)', r'new \1(getContext())', s)
s = s.replace('AlbumOverlay.this', 'AlbumOverlay.this.getContext()')
s = s.replace('getResources()', 'getContext().getResources()')
s = s.replace('getSharedPreferences(', 'getContext().getSharedPreferences(')
s = s.replace('getContentResolver()', 'getContext().getContentResolver()')

open(dst, 'w', encoding='utf-8').write(s)
print('written', dst, len(s), 'chars')
print('bare runOnUiThread refs:', s.count('runOnUiThread'))
print('getContext occurrences:', s.count('getContext()'))
