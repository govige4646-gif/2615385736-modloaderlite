local tbMod = GameMain:NewMod("ModLoaderLite")


function tbMod:OnBeforeInit()
  xlua.private_accessible(CS.XLua.LuaEnv)
  xlua.private_accessible(CS.XLua.ObjectTranslator)
  local thisData = CS.ModsMgr.Instance:FindMod("ModLoaderLite", nil, true)
  local thisPath = thisData.Path
  local mllFile = CS.System.IO.Path.Combine(thisPath, "ModLoaderLite.dll")
  local asm = CS.System.Reflection.Assembly.LoadFrom(mllFile)
  CS.XiaWorld.LuaMgr.Instance.Env.translator.assemblies:Add(asm)
  CS.ModLoaderLite.MLLMain.LoadDep()
  CS.ModLoaderLite.MLLMain.Init()
end

function tbMod:OnEnter()
  CS.ModLoaderLite.MLLMain.Load()
end

function tbMod:OnSave()--系统会将返回的table存档 table应该是纯粹的KV
  CS.ModLoaderLite.MLLMain.Save()
end