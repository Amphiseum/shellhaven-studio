use crate::core::directory::{self, FileEntry, OpenedDirectory};
use std::fs;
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
    directory::list_directory_children(&path).map_err(|error| error.to_string())
}

#[tauri::command(async)]
#[allow(clippy::needless_pass_by_value)]
pub(crate) fn read_file(path: PathBuf) -> Result<String, String> {
    fs::read_to_string(&path).map_err(|error| error.to_string())
}

#[tauri::command(async)]
#[allow(clippy::needless_pass_by_value)]
pub(crate) fn write_file(path: PathBuf, contents: String) -> Result<(), String> {
    fs::write(&path, contents).map_err(|error| error.to_string())
}
