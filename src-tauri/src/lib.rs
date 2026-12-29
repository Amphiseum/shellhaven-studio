mod app;
mod core;

use crate::core::directory;
use app::commands;

#[cfg_attr(mobile, tauri::mobile_entry_point)]
pub fn run() {
    tauri::Builder::default()
        .manage(directory::directory_from_args(std::env::args_os()))
        .invoke_handler(tauri::generate_handler![
            commands::directory::opened_directory,
            commands::directory::list_directory,
            commands::directory::read_file,
            commands::directory::write_file
        ])
        .setup(|app| {
            if cfg!(debug_assertions) {
                app.handle().plugin(
                    tauri_plugin_log::Builder::default()
                        .level(log::LevelFilter::Info)
                        .build(),
                )?;
            }
            Ok(())
        })
        .run(tauri::generate_context!())
        .expect("error while building tauri application");
}
