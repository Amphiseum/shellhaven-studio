use crate::core::directory::{self, FileEntry, OpenedDirectory};
use std::path::PathBuf;
use tauri::State;

#[tauri::command]
#[allow(clippy::needless_pass_by_value)]
pub(crate) fn opened_directory(opened: State<'_, OpenedDirectory>) -> Option<PathBuf> {
    opened.0.clone()
}

#[tauri::command(async)]
#[allow(clippy::needless_pass_by_value)]
pub(crate) fn list_directory(path: PathBuf) -> Result<Vec<FileEntry>, String> {
    println!("path: {path:?}");

    directory::list_directory_children(&path)
        .map_err(|error| format!("Cannot open {}: {error}", path.display()))
}
