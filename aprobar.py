import importlib.util
spec = importlib.util.spec_from_file_location("guardian", "arkhe-zero/guardian.py")
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)
mod.aprobar('aafaa292a91d4637c9e8dc4b650b439d891c820ba98333785c8768445cf50f9a')
