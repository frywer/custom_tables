module CustomTables
  module Patches
    # Redmine 7 added a before_create callback (Journal#add_watcher) that
    # auto-watches the journalized object. It assumes an Issue (assigned_to,
    # set_watcher, ...), so saving a note on a custom entity raised
    # NoMethodError. Only run it for issues.
    module JournalPatch
      private

      def add_watcher
        return true unless journalized.is_a?(Issue)

        super
      end
    end
  end
end

if Journal.private_method_defined?(:add_watcher) || Journal.method_defined?(:add_watcher)
  Journal.prepend(CustomTables::Patches::JournalPatch)
end
