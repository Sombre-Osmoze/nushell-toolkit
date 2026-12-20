use ../library/paths.nu directory

use widgets/git.widget.nu git_widget
use widgets/path.widget.nu path_widget
use widgets/swift.widget.nu swift_widget
use widgets/android.widget.nu android_widget
use widgets/userhost.widget.nu userhost_widget
use widgets/node.widget.nu node_widget


export module dashboard {
    export def create_left_prompt []: nothing -> string {
        # Get the current working directory tree.
        let tree = directory tree $env.PWD

        mut widgets = []
        if (userhost_widget is_needed) {
            $widgets = ($widgets | append (userhost_widget left_prompt))
        }
        if (git_widget is_needed $tree.path) {
            $widgets = ($widgets | append (git_widget left_prompt))
        }
        if (swift_widget is_needed $tree.path) {
            $widgets = ($widgets | append (swift_widget left_prompt $tree.path))
        }
        if (android_widget is_needed $tree.path) {
            $widgets = ($widgets | append (android_widget left_prompt $tree.path))
        }
        if (node_widget is_needed $tree.path) {
            $widgets = ($widgets | append (node_widget left_prompt $tree.path))
        }
        if (path_widget is_needed) {
            $widgets = ($widgets | append (path_widget left_prompt))
        }
        $widgets | str join "\n"
    }
}
