use serde::Serialize;
use std::ffi::OsString;
use std::fs;
use std::io;
use std::path::{Path, PathBuf};

#[derive(Debug)]
pub(crate) struct OpenedDirectory(pub(crate) Option<PathBuf>);

#[derive(Debug, Serialize)]
pub(crate) struct FileEntry {
    name: String,
    path: String,
    is_directory: bool,
}

pub(crate) fn directory_from_args(args: impl IntoIterator<Item = OsString>) -> OpenedDirectory {
    OpenedDirectory(args.into_iter().nth(1).map(PathBuf::from))
}

pub(crate) fn list_directory_children(path: &Path) -> io::Result<Vec<FileEntry>> {
    let mut entries = fs::read_dir(path)?
        .map(|entry| to_file_entry(&entry?))
        .collect::<io::Result<Vec<FileEntry>>>()?;
    entries.sort_by_cached_key(|entry| (!entry.is_directory, entry.name.to_lowercase()));
    Ok(entries)
}

fn to_file_entry(entry: &fs::DirEntry) -> io::Result<FileEntry> {
    Ok(FileEntry {
        name: entry.file_name().to_string_lossy().into_owned(),
        path: entry.path().to_string_lossy().into_owned(),
        is_directory: entry.file_type()?.is_dir(),
    })
}
