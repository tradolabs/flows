mod helpers;
mod plugin;
mod types;

fn main() -> std::process::ExitCode {
    flows_node::sdk::run::<plugin::Flow>()
}
