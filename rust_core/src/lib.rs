type Callback = extern "C" fn(/* thread_id */ u64,  /* count */ u64);

#[unsafe(no_mangle)]
pub extern "C" fn spawn_caller(thread_id: u64, callback: Callback) {
    std::thread::spawn(move || {
        for count in 0.. {
            callback(thread_id, count) 
        }
    }) ;
}

fn spawn_caller(thread_id: u64, callback: fn(u64, u64)) {

    std::thread::spawn(move || {
        for count in 0.. {
            callback(thread_id, count) 
        }
    }) ;

}

