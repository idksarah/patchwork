# Pin npm packages by running ./bin/importmap

pin "application"
# Remove the importmap pin for dragula since we are using the gem's global asset
# pin "dragula", to: "dragula/dragula.js" # @3.7.3
pin "atoa" # @1.0.0
pin "contra/emitter", to: "contra--emitter.js" # @1.9.4
pin "crossvent" # @1.5.5
pin "custom-event" # @1.0.1
pin "process" # @2.1.0
pin "ticky" # @1.0.1
