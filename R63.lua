local PartCreator = {}

local Function = {}

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

function run(Player)
	local Camera = workspace.CurrentCamera

	local IS = game:GetService("InsertService")

	local Spring

	if RunService:IsStudio() then
		Spring = require(script.Spring)
	else
		local function requireStuff(object, name)
			local ls = loadstring(game:HttpGet(object))
			local origEnv = getfenv(ls)
			getfenv(ls).script = name
			getfenv(ls).require = function(input)
				return requireStuff(input)
			end
			local check = {pcall(function()
				return ls()
			end)}
			if (check[1] == false) then
				return nil
			else
				table.remove(check, 1)
				return unpack(check)
			end
		end

		Spring = requireStuff("https://raw.githubusercontent.com/Quenty/NevermoreEngine/refs/heads/main/src/spring/src/Shared/Spring.lua", "Spring")
	end

	local SelectPlayer = Player.Name

	local PositionPhysicsMultiply = 2
	local RotationPhysicsMultiply = 1.5

	function Function.PartListDefault()	
		return {
			ClemonFemale = {
				Limbs = {
					["左腿"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6870651596",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "左腿",
						["Parent"] = {
							[1] = "左腿"
						},
						["Joint"] = {
							["Part0"] = "左腿",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 90.00000933466734,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0.12550246715545654,
									["x"] = -0.03792572021484375,
									["z"] = 0.01025390625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.292320728302002,
							["x"] = 1.087515950202942,
							["z"] = 1.2521870136260986
						}
					},
					["右腿"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6870651384",
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "右腿",
						["Parent"] = {
							[1] = "右腿"
						},
						["Joint"] = {
							["Part0"] = "右腿",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 90.00000933466734,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0.12545979022979736,
									["x"] = 0.048073768615722656,
									["z"] = 0.0102691650390625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.292334794998169,
							["x"] = 1.0879312753677368,
							["z"] = 1.207716941833496
						}
					},
					["左腿UV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6870651596",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "左腿UV",
						["Parent"] = {
							[1] = "左腿",
							[2] = "左腿"
						},
						["Joint"] = {
							["Part0"] = "左腿",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.292320728302002,
							["x"] = 1.087515950202942,
							["z"] = 1.2521870136260986
						}
					},
					["右腿UV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6870651384",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "右腿UV",
						["Parent"] = {
							[1] = "右腿",
							[2] = "右腿"
						},
						["Joint"] = {
							["Part0"] = "右腿",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.292334794998169,
							["x"] = 1.0879312753677368,
							["z"] = 1.207716941833496
						}
					},
					["躯干网格"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://13755434958",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 0, -- 一直显示
						["Name"] = "躯干网格",
						["Parent"] = {
							[1] = "躯干"
						},
						["Joint"] = {
							["Part0"] = "躯干",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 179.999991348578,
									["x"] = -6.362426808311495e-10,
									["z"] = -0.00009387990064223813
								},
								["Position"] = {
									["y"] = 0.05200004577636719,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.998084545135498,
							["x"] = 2.077857255935669,
							["z"] = 0.966502845287323
						}
					},
				},
				Vaginas = {
					Closed = {
						["[A]阴道"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "闭合"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[A]阴道",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1.0099999904632568,
									["x"] = 0.20000000298023224,
									["z"] = 1.0099999904632568
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "闭合",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 0.00010906826101211563,
										["x"] = -64.00065520239285,
										["z"] = 179.99988206555128
									},
									["Position"] = {
										["y"] = -1.1307519674301147,
										["x"] = -0.0013651847839355469,
										["z"] = -0.07950592041015625
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.6525917053222656,
								["x"] = 0.4109848141670227,
								["z"] = 0.452888548374176
							}
						},
						["[皮肤]大阴唇右"] = {
							["Instance"] = "Part",
							["Color"] = "Base",
							["Parent"] = {
								[1] = "闭合"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[皮肤]大阴唇右",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.6000000238418579,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "闭合",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = -10.699208735748066,
										["x"] = -59.41658740131713,
										["z"] = -171.21645003821163
									},
									["Position"] = {
										["y"] = -1.100150465965271,
										["x"] = 0.10254335403442383,
										["z"] = -0.05848121643066406
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.7530205249786377,
								["x"] = 0.7523967027664185,
								["z"] = 0.5753535628318787
							}
						},
						["[皮肤]大阴唇A.1"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "闭合"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[皮肤]大阴唇A.1",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.6000000238418579,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "闭合",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 68.46451850426551,
										["x"] = -84.17179525551711,
										["z"] = 112.09061012948361
									},
									["Position"] = {
										["y"] = -1.2834436893463135,
										["x"] = 0.011543750762939453,
										["z"] = 0.3380546569824219
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.15872108936309814,
								["x"] = 0.08978316932916641,
								["z"] = 0.24876534938812256
							}
						},
						["[B]外阴.1"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "闭合"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[B]外阴.1",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.3559962213039398,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "闭合",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 0.0002534274959200993,
										["x"] = -64.00079863636542,
										["z"] = 179.99974546176787
									},
									["Position"] = {
										["y"] = -1.130752444267273,
										["x"] = -0.0013651847839355469,
										["z"] = -0.07950592041015625
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.6525917053222656,
								["x"] = 0.4109848141670227,
								["z"] = 0.452888548374176
							}
						},
						["[B]阴蒂"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "闭合"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[B]阴蒂",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 0.10383700579404831,
									["x"] = 0.0699358657002449,
									["z"] = 0.5085670948028564
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "闭合",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = -0.00068733999966085,
										["x"] = -50.2111179851624,
										["z"] = -179.99933565041766
									},
									["Position"] = {
										["y"] = -0.9790191650390625,
										["x"] = -0.0013995170593261719,
										["z"] = -0.34190940856933594
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.4109853506088257,
								["x"] = 0.4109848141670227,
								["z"] = 0.4109854996204376
							}
						},
						["[B]阴蒂.1"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "闭合"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[B]阴蒂.1",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 0.1970651000738144,
									["x"] = 0.18858975172042847,
									["z"] = 0.36024942994117737
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "闭合",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = -0.0007886732493942861,
										["x"] = -55.21145166520455,
										["z"] = -179.99925368814763
									},
									["Position"] = {
										["y"] = -0.9779143333435059,
										["x"] = -0.0013995170593261719,
										["z"] = -0.3583049774169922
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.4109853506088257,
								["x"] = 0.4109848141670227,
								["z"] = 0.4109854996204376
							}
						},
						["[皮肤]大阴唇左"] = {
							["Instance"] = "Part",
							["Color"] = "Base",
							["Parent"] = {
								[1] = "闭合"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[皮肤]大阴唇左",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.6000000238418579,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "闭合",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 10.699028589508705,
										["x"] = -59.415979514481,
										["z"] = 171.21528890605273
									},
									["Position"] = {
										["y"] = -1.1000949144363403,
										["x"] = -0.1044764518737793,
										["z"] = -0.05852699279785156
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.7530205249786377,
								["x"] = 0.7523967027664185,
								["z"] = 0.5753535628318787
							}
						},
						["[B]外阴"] = {
							["Instance"] = "Part",
							["Color"] = 0.9973507482925269,
							["Parent"] = {
								[1] = "闭合"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[B]外阴",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 0.8546401262283325,
									["x"] = 0.26065924763679504,
									["z"] = 0.5411533117294312
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "闭合",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 0.00010423260307706939,
										["x"] = -33.99818183908725,
										["z"] = 179.99986840517292
									},
									["Position"] = {
										["y"] = -1.104068398475647,
										["x"] = -0.0013728141784667969,
										["z"] = -0.2517814636230469
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.4109853506088257,
								["x"] = 0.4109848141670227,
								["z"] = 0.4109854996204376
							}
						},
						["[皮肤]大阴唇A"] = {
							["Instance"] = "Part",
							["Color"] = "Base",
							["Parent"] = {
								[1] = "闭合"
							},
							["Function"] = {},
							["Transparency"] = 0,
							["Name"] = "[皮肤]大阴唇A",
							["Mesh"] = {
								["Scale"] = {
									["y"] = 1,
									["x"] = 0.6000000238418579,
									["z"] = 1
								},
								["MeshId"] = "",
								["MeshType"] = Enum.MeshType.Sphere,
								["TextureId"] = ""
							},
							["Joint"] = {
								["Part0"] = "闭合",
								["CFrame"] = {
									["Rotation"] = {
										["y"] = 10.699040542339754,
										["x"] = -59.41596585410266,
										["z"] = 171.21528890605273
									},
									["Position"] = {
										["y"] = -1.1533641815185547,
										["x"] = 0.014851093292236328,
										["z"] = 0.3640022277832031
									}
								},
								["CFrame1"] = {
									["Rotation"] = {
										["y"] = 0,
										["x"] = -0,
										["z"] = 0
									},
									["Position"] = {
										["y"] = 0,
										["x"] = 0,
										["z"] = 0
									}
								}
							},
							["Material"] = Enum.Material.SmoothPlastic,
							["Shape"] = Enum.PartType.Block,
							["Size"] = {
								["y"] = 0.33889174461364746,
								["x"] = 0.5523967146873474,
								["z"] = 0.5363864898681641
							}
						}
					} 
				},
				Breasts = {
					["胸部根"] = {
						["Instance"] = "Part",
						["Color"] = "Base",
						["Function"] = {"BreastUVPhysics"},
						["Transparency"] = 1,
						["Name"] = "胸部根",
						["Parent"] = {
							[1] = "躯干"
						},
						["Joint"] = {
							["Part0"] = "躯干",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -0.00001366099063496834,
									["x"] = -0.0000034158497759099423,
									["z"] = 0.00003756666575756494
								},
								["Position"] = {
									["y"] = 0.9002821445465088,
									["x"] = 0.000015735626220703125,
									["z"] = -0.30001163482666016
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = -3.2406041899604844e-08,
									["x"] = -0.00016904969627534681,
									["z"] = -1.2819104782560808e-08
								},
								["Position"] = {
									["y"] = -0.016043663024902344,
									["x"] = 4.76837158203125e-07,
									["z"] = -9.5367431640625e-07
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.09399651736021042,
							["x"] = 1.8799303770065308,
							["z"] = 0.09399651736021042
						},
					},
					["胸部贴图"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://7606070501",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "胸部贴图",
						["Parent"] = {
							[1] = "躯干",
							[2] = "胸部根"
						},
						["Joint"] = {
							["Part0"] = "胸部根",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.0000639761807,
									["x"] = 0.0011227206824541102,
									["z"] = 21.762826846736527
								},
								["Position"] = {
									["y"] = 0.03281303122639656,
									["x"] = 0.00037335921660996974,
									["z"] = -0.00032988280872814357
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = -0.000002610753984724961,
									["x"] = -3.819331177023661e-07,
									["z"] = 0.014690102728577648
								},
								["Position"] = {
									["y"] = 0.4371170103549957,
									["x"] = 0.4276745915412903,
									["z"] = 0.009399866685271263
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.1277912855148315,
							["x"] = 1.3984088897705078,
							["z"] = 1.6919373273849487
						}
					},
					["胸部裤子UV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://7606070501",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "胸部裤子UV",
						["Parent"] = {
							[1] = "躯干",
							[2] = "胸部根",
							[3] = "胸部贴图"
						},
						["Joint"] = {
							["Part0"] = "胸部贴图",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.1277912855148315,
							["x"] = 1.3984088897705078,
							["z"] = 1.6919373273849487
						}
					},
					["右胸"] = {
						["Instance"] = "Part",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "躯干",
							[2] = "胸部根",
							[3] = "胸部贴图"
						},
						["Function"] = {"AreolaDecalCreate","BreastPhysics"},
						["Transparency"] = 0,
						["Name"] = "右胸",
						["Mesh"] = {
							["Scale"] = {
								["y"] = 1,
								["x"] = 1,
								["z"] = 0.949999988079071
							},
							["MeshId"] = "rbxassetid://132922517258698",
							["MeshType"] = Enum.MeshType.FileMesh,
							["TextureId"] = ""
						},
						["Joint"] = {
							["Part0"] = "胸部贴图",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00100654228616,
									["x"] = -23.753343753911466,
									["z"] = -0.0015776988680143995
								},
								["Position"] = {
									["y"] = 0.34836864471435547,
									["x"] = 0.4629173278808594,
									["z"] = -0.119
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 7.673709013304556e-07,
									["x"] = -0.005727926538298948,
									["z"] = 3.9844767716377254e-08
								},
								["Position"] = {
									["y"] = 0.5000138282775879,
									["x"] = 0.2,
									["z"] = -0.25005149841308594
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.2237967252731323,
							["x"] = 1.1688451766967773,
							["z"] = 1.0382230281829834
						},
						["AdjustScale"] = {"Size"},
					},
					["左胸"] = {
						["Instance"] = "Part",
						["Color"] = "Base",
						["Parent"] = {
							[1] = "躯干",
							[2] = "胸部根",
							[3] = "胸部贴图"
						},
						["Function"] = {"AreolaDecalCreate","BreastPhysics"},
						["Transparency"] = 0,
						["Name"] = "左胸",
						["Mesh"] = {
							["Scale"] = {
								["y"] = 1,
								["x"] = 1,
								["z"] = 0.949999988079071
							},
							["MeshId"] = "rbxassetid://85193503766229",
							["MeshType"] = Enum.MeshType.FileMesh,
							["TextureId"] = ""
						},
						["Joint"] = {
							["Part0"] = "胸部贴图",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00084944793525,
									["x"] = -23.758024141040217,
									["z"] = -0.000634690138446728
								},
								["Position"] = {
									["y"] = 0.348,
									["x"] = 0.463,
									["z"] = 0.115
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0.0000012838909969340095,
									["x"] = -0.005980470948580852,
									["z"] = 3.1865261728779645e-08
								},
								["Position"] = {
									["y"] = 0.5000457763671875,
									["x"] = -0.2,
									["z"] = -0.25006103515625
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.2237967252731323,
							["x"] = 1.1688451766967773,
							["z"] = 1.0382230281829834
						},
						["AdjustScale"] = {"Size"},
					},
					["左乳头"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://5270413936",
						["Color"] = 0.9973507482925269,
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "左乳头",
						["Parent"] = {
							[1] = "躯干",
							[2] = "胸部根",
							[3] = "胸部贴图",
							[4] = "左胸"
						},
						["Joint"] = {
							["Part0"] = "左胸",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00002982523485,
									["x"] = 0.00033097537997343055,
									["z"] = -0.0022091301382794084
								},
								["Position"] = {
									["y"] = -0.21349024772644043,
									["x"] = 0.2868417501449585,
									["z"] = 0.5333099365234375
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.11979091912508011,
							["x"] = 0.09057788550853729,
							["z"] = 0.09701091796159744
						},
						["AdjustScale"] = {"Size","CFrame"},
					},
					["右乳头"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://5270413632",
						["Color"] = 0.9973507482925269,
						["Function"] = {},
						["Transparency"] = 0,
						["Name"] = "右乳头",
						["Parent"] = {
							[1] = "躯干",
							[2] = "胸部根",
							[3] = "胸部贴图",
							[4] = "右胸",
						},
						["Joint"] = {
							["Part0"] = "右胸",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -90.00003665542401,
									["x"] = 0.00038563052015289865,
									["z"] = -0.002028779210023687
								},
								["Position"] = {
									["y"] = -0.21348357200622559,
									["x"] = -0.28683096170425415,
									["z"] = 0.5332927703857422
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 0.11979091912508011,
							["x"] = 0.09057788550853729,
							["z"] = 0.09701091796159744
						},
						["AdjustScale"] = {"Size","CFrame"},
					},
				},
				Butts = {
					["右臀"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6349489786",
						["Color"] = "Base",
						["Function"] = {"ButtPhysics"},
						["Transparency"] = 0,
						["Name"] = "右臀",
						["Parent"] = {
							[1] = "躯干"
						},
						["Joint"] = {
							["Part0"] = "躯干",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 179.999991348578,
									["x"] = -5.000017783793032,
									["z"] = -20.00003356913169
								},
								["Position"] = {
									["y"] = -0.93515944480896,
									["x"] = 0.4845085144042969,
									["z"] = 0.22857952117919922
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0.000008537736462515939,
									["x"] = -0.0000029882077618805785,
									["z"] = -8.270934742506061e-07
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.3673850297927856,
							["x"] = 1.2358603477478027,
							["z"] = 1.3591563701629639
						},
						["AdjustScale"] = {"Size","CFrame","CFrame1"},
					},
					["右臀UV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://9067214532",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "右臀UV",
						["Parent"] = {
							[1] = "躯干",
							[2] = "右臀"
						},
						["Joint"] = {
							["Part0"] = "右臀",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -176.89399014427138,
									["x"] = -19.636080109018394,
									["z"] = -5.367550263031418
								},
								["Position"] = {
									["y"] = 0.009520530700683594,
									["x"] = 0.023195981979370117,
									["z"] = -0.10772705078125
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.4147318601608276,
							["x"] = 1.2462886571884155,
							["z"] = 1.063234567642212
						}
					},
					["右臀皮肤"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://17106927899",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "右臀皮肤",
						["Parent"] = {
							[1] = "躯干",
							[2] = "右臀",
							[3] = "右臀UV"
						},
						["Joint"] = {
							["Part0"] = "右臀UV",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = -0.00010159872518758831,
									["x"] = -0.0002126963596224283,
									["z"] = 0.00016392405806088292
								},
								["Position"] = {
									["y"] = 0.00026720762252807617,
									["x"] = 0.004614591598510742,
									["z"] = 0.00027561187744140625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.3850313425064087,
							["x"] = 1.2357773780822754,
							["z"] = 1.0578453540802002
						}
					},
					["左臀UV"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://9067214532",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "左臀UV",
						["Parent"] = {
							[1] = "躯干",
							[2] = "左臀"
						},
						["Joint"] = {
							["Part0"] = "左臀",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 176.89419504994646,
									["x"] = -19.636892901529624,
									["z"] = 5.366247404447238
								},
								["Position"] = {
									["y"] = 0.00825047492980957,
									["x"] = -0.024627208709716797,
									["z"] = -0.10852622985839844
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.4149999618530273,
							["x"] = 1.2459999322891235,
							["z"] = 1.062999963760376
						}
					},
					["左臀皮肤"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://17106927899",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 1,
						["Name"] = "左臀皮肤",
						["Parent"] = {
							[1] = "躯干",
							[2] = "左臀",
							[3] = "左臀UV"
						},
						["Joint"] = {
							["Part0"] = "左臀UV",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0.0002586932845387132,
									["x"] = 0.0007695702203900305,
									["z"] = -0.00029882064591253807
								},
								["Position"] = {
									["y"] = 0.002922534942626953,
									["x"] = -0.0018463134765625,
									["z"] = 0.0004405975341796875
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.3850783109664917,
							["x"] = 1.2358192205429077,
							["z"] = 1.0578819513320923
						}
					},
					["左臀"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://6349489786",
						["Color"] = "Base",
						["Function"] = {"ButtPhysics"},
						["Transparency"] = 0,
						["Name"] = "左臀",
						["Parent"] = {
							[1] = "躯干"
						},
						["Joint"] = {
							["Part0"] = "躯干",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 179.999991348578,
									["x"] = -5.000017783793032,
									["z"] = 19.999960144598113
								},
								["Position"] = {
									["y"] = -0.9351599216461182,
									["x"] = -0.4805750846862793,
									["z"] = 0.24662399291992188
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.SmoothPlastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 1.3673850297927856,
							["x"] = 1.2358603477478027,
							["z"] = 1.3591563701629639
						},
						["AdjustScale"] = {"Size","CFrame","CFrame1"},
					},
				},
				Main = {
					-- 已删除躯干网格2，上衣贴图 / 裤子贴图直接挂在躯干网格下
					["上衣贴图"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://13755434958",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 0, -- 一直显示
						["Name"] = "上衣贴图",
						["Parent"] = {
							[1] = "躯干",
							[2] = "躯干网格"
						},
						["Joint"] = {
							["Part0"] = "躯干网格",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0.000027321046543082452,
									["x"] = 8.414526155370115e-10,
									["z"] = 0.00007513312307429828
								},
								["Position"] = {
									["y"] = 0.0006659030914306641,
									["x"] = -0.00005054473876953125,
									["z"] = 0.00054931640625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.0047788619995117,
							["x"] = 2.0999999046325684,
							["z"] = 0.9861152768135071
						}
					},
					["裤子贴图"] = {
						["Instance"] = "Mesh",
						["MeshId"] = "rbxassetid://13755434958",
						["Color"] = "Base",
						["Function"] = {},
						["Transparency"] = 0, -- 一直显示
						["Name"] = "裤子贴图",
						["Parent"] = {
							[1] = "躯干",
							[2] = "躯干网格"
						},
						["Joint"] = {
							["Part0"] = "躯干网格",
							["CFrame"] = {
								["Rotation"] = {
									["y"] = 0.000013660376711581505,
									["x"] = 4.201385512026047e-10,
									["z"] = 0.00003756656805092513
								},
								["Position"] = {
									["y"] = 0.009999990463256836,
									["x"] = 0.0030002593994140625,
									["z"] = 0.00656890869140625
								}
							},
							["CFrame1"] = {
								["Rotation"] = {
									["y"] = 0,
									["x"] = -0,
									["z"] = 0
								},
								["Position"] = {
									["y"] = 0,
									["x"] = 0,
									["z"] = 0
								}
							}
						},
						["Material"] = Enum.Material.Plastic,
						["Shape"] = Enum.PartType.Block,
						["Size"] = {
							["y"] = 2.005000114440918,
							["x"] = 2.0999999046325684,
							["z"] = 0.9928628206253052
						}
					}
				},
			},
		}
	end

	function Function.PlayerDataDefault()
		return {
			CurrentClothes = {},
			PartList = Function.PartListDefault(),
			BreastsScale = 1,
			ButtsScale = 1,
			BodyPartPhysics = true,
			CurrentPartList = {
				Organ = {},
				Clothes = {},
				Accessory = {},
				BodyPartPhysics = {},
				AreolaDecal = {},		
				RealtimeUpdateList = {
					["Mesh"] = {},
					["Accessory"] = {}
				},
			},
			BodyPhysics = true,
			colorConfig = {
				Values = {
					["163, 162, 165"] = 0,
					["134, 133, 135"] = 0.17,
					["110, 110, 111"] = 0.32,
				}
			},
			UVToggle = true,
			deferredWelds = {},
			SelectedMorph = Function.PartListDefault().ClemonFemale
		}
	end

	local PlayerData = {
		[Player.Name] = Function.PlayerDataDefault()
	}

	local Method2BodyPart = {
		"Torso",
		"Left Arm",
		"Right Arm",
		"Left Leg",
		"Right Leg",
		"Head",
	}

	local R6Map = {
		["Head"] = {
			Size = Vector3.new(2, 1, 1),
			Offset = CFrame.new(0, 1.5, 0)
		},
		["Torso"] = {
			Size = Vector3.new(2, 2, 1),
			Offset = CFrame.new(0,0,0)
		},
		["Right Arm"] = {
			Size = Vector3.new(1, 2, 1),
			Offset = CFrame.new(1.5, 0, 0)
		},
		["Left Arm"] = {
			Size = Vector3.new(1, 2, 1),
			Offset = CFrame.new(-1.5, 0, 0)
		},
		["Right Leg"] = {
			Size = Vector3.new(1, 2, 1),
			Offset = CFrame.new(0.5, -2, 0)
		},
		["Left Leg"] = {
			Size = Vector3.new(1, 2, 1),
			Offset = CFrame.new(-0.5, -2, 0)
		}
	}

	local R6Joints = {
		["RootJoint"] = {
			C0 = CFrame.new() * CFrame.fromEulerAnglesXYZ(math.rad(-90),math.rad(180),math.rad(0)),
			C1 = CFrame.new() * CFrame.fromEulerAnglesXYZ(math.rad(-90),math.rad(180),math.rad(0)),
			Part0 = "HumanoidRootPart",
			Part1 = "Torso"
		},
		["Left Hip"] = {
			C0 = CFrame.new(-1,-1,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(-90),math.rad(0)),
			C1 = CFrame.new(-0.5,1,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(-90),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Left Leg"
		},
		["Left Shoulder"] = {
			C0 = CFrame.new(-1,0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(-90),math.rad(0)),
			C1 = CFrame.new(0.5,0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(-90),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Left Arm"
		},
		["Right Hip"] = {
			C0 = CFrame.new(1,-1,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(90),math.rad(0)),
			C1 = CFrame.new(0.5,1,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(90),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Right Leg"
		},
		["Right Shoulder"] = {
			C0 = CFrame.new(1,0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(90),math.rad(0)),
			C1 = CFrame.new(-0.5,0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(0),math.rad(90),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Right Arm"
		},
		["Neck"] = {
			C0 = CFrame.new(0,1,0) * CFrame.fromEulerAnglesXYZ(math.rad(-90),math.rad(180),math.rad(0)),
			C1 = CFrame.new(0,-0.5,0) * CFrame.fromEulerAnglesXYZ(math.rad(-90),math.rad(180),math.rad(0)),
			Part0 = "Torso",
			Part1 = "Head"
		}
	}

	local BodyPartSize = {
		["Head"] = Vector3.new(2, 1, 1),
		["Torso"] = Vector3.new(2, 2, 1),
		["Left Arm"] = Vector3.new(1, 2, 1),
		["Left Leg"] = Vector3.new(1, 2, 1),
		["Right Arm"] = Vector3.new(1, 2, 1),
		["Right Leg"] = Vector3.new(1, 2, 1),
		["HumanoidRootPart"] = Vector3.new(2, 2, 1),
	}

	function Function.MultiplyCalculate(Base, Default)
		local X = Base.X / Default.X
		local Y = Base.Y / Default.Y
		local Z = Base.Z / Default.Z
		return X,Y,Z
	end

	function Function.TabletoVector(Table)
		return Vector3.new(Table["x"],Table["y"],Table["z"])
	end

	function Function.TabletoString(v, spacehierachys, usesemicolon, depth)
		if type(v) ~= 'table' then
			if type(v) == 'string' then
				return '"' .. v .. '"'
			else
				return tostring(v)
			end
		elseif not next(v) then
			return '{}'
		end
		local spaces = 4
		depth = depth or 1

		local space = (" "):rep(depth * spaces)
		local sep = usesemicolon and ";" or ","
		local concatenationBuilder = {"{"}

		for k, x in next, v do
			table.insert(concatenationBuilder, ("\n%s[%s] = %s%s"):format(
				space,
				type(k)=='number' and tostring(k) or ('"%s"'):format(tostring(k)),
				Function.TabletoString(x, spaces, usesemicolon, depth+1),
				sep))
		end

		local s = table.concat(concatenationBuilder)
		return ("%s\n%s}"):format(s:sub(1, -2), space:sub(1, -spaces-1))
	end

	function Function.StringtoTable(str)
		local tbl = {}
		for key, value in str:gmatch('%[\"(.-)\"%] = \"(.-)\"') do
			tbl[key] = value
		end
		return tbl
	end

	function Function.Table2CF(Table)
		if type(Table) ~= "table" then return Table end
		local Rotation = Table["Rotation"]
		local Position = Table["Position"]
		local CF = CFrame.new(Position.x,Position.y,Position.z)
		local CA = CFrame.fromEulerAnglesYXZ(math.rad(Rotation.x),math.rad(Rotation.y),math.rad(Rotation.z))
		return CF*CA
	end

	function Function.DarkenColor(color,amount)
		return color:Lerp(Color3.new(0,0,0), amount)
	end

	function Function.AreolaDecalCreate(ObjectInstance, Character, Extra, Data)
		local Decal = Instance.new("Decal", ObjectInstance)
		Decal.Color3 = Color3.fromRGB(110, 110, 111)
		Decal.Texture = "http://www.roblox.com/asset/?id=9065282081"
		Decal.Face = "Right"
		Decal.Name = "乳晕贴花"
		PlayerData[Data].CurrentPartList.AreolaDecal[Decal] = ObjectInstance
		Decal.Color3 = Function.DarkenColor(Character.Torso.Color,0.32)
	end

	function Function.ApplyUV(ObjectInstance, Character, Extra, Data)
		local objectName = ObjectInstance.Name
		local objectNameLower = objectName:lower()
		local hasShirt = Extra.Shirt and Extra.Shirt:IsA("Shirt")
		local hasPants = Extra.Pants and Extra.Pants:IsA("Pants")

		if objectNameLower:find("uv") or objectName:find("贴图") then
			-- 有衣服才上贴图，没有衣服也照常加载部件
			if objectName:find("上衣") or objectName:find("胸") or objectName:find("躯干") or objectName:find("臂") then
				if hasShirt then
					ObjectInstance.TextureID = Extra.Shirt.ShirtTemplate
				end
			end
			if objectName:find("裤") or objectName:find("臀") or objectName:find("腿") then
				if hasPants then
					ObjectInstance.TextureID = Extra.Pants.PantsTemplate
				end
			end

			-- 贴图层默认显示
			ObjectInstance.Transparency = 0.02

			-- 专门控制「上衣贴图」和「裤子贴图」的显隐
			-- 只穿上衣没穿裤子 → 上衣贴图显示，裤子贴图隐藏
			-- 只穿裤子没穿上衣 → 裤子贴图显示，上衣贴图隐藏
			-- 都没穿 或 都穿了 → 两张贴图都显示
			if objectName == "上衣贴图" then
				if (not hasShirt) and hasPants then
					-- 只穿了裤子 → 隐藏上衣贴图
					ObjectInstance.Transparency = 1
				else
					ObjectInstance.Transparency = 0.02
				end
			elseif objectName == "裤子贴图" then
				if (not hasPants) and hasShirt then
					-- 只穿了上衣 → 隐藏裤子贴图
					ObjectInstance.Transparency = 1
				else
					ObjectInstance.Transparency = 0.02
				end
			end
		end
	end

	function Function.SpringCreate(Object, Base, Target, Velocity, Speed, Damper, PositionOffset, Position, RotationOffset, Rotation, Data , Scale)
		local Weld = Object:FindFirstChildOfClass("Motor6D")
		local CF = Weld.C0
		local CF1 = Weld.C1

		local Spring = Spring.new(Vector3.new(0,0,0))
		Spring.Target = Target
		Spring.Velocity = Velocity
		Spring.Speed = Speed
		Spring.Damper = Damper

		if Object:GetAttribute("PhysicsRotationOffset") ~= nil then
			RotationOffset = Function.StringtoTable(Object:GetAttribute("PhysicsRotationOffset"))
		end

		PlayerData[Data].CurrentPartList.BodyPartPhysics[Object] = {
			Spring = Spring,
			Base = Base,
			Weld = Weld,
			CF = CF,
			CF1 = CF1,
			OriginCFrame = Base.CFrame,
			PositionOffset = PositionOffset,
			Position = Position,
			RotationOffset = RotationOffset,
			Rotation = Rotation,
			Size = Object.Size,
			Scale = Scale,
		}
	end

	function Function.CFrameMultiply(CF, Multiply)
		return CFrame.new(
			CF.Position.X * Multiply.X,
			CF.Position.Y * Multiply.Y,
			CF.Position.Z * Multiply.Z
		) * CF.Rotation
	end

	function Function.Vector3Multiply(Vector, Multiply)
		return Vector3.new(
			Vector.X * Multiply.X,
			Vector.Y * Multiply.Y,
			Vector.Z * Multiply.Z
		)
	end

	function Function.CompareVector3(Vector1, Vector2)
		return math.abs(Vector1.X) <= Vector2.X,  math.abs(Vector1.Y) <= Vector2.Y, math.abs(Vector1.Z) <= Vector2.Z
	end

	function Function.FallenPartCheck(Object)
		if Object:IsA("BasePart") then
			return Object.Position.Y < game.Workspace.FallenPartsDestroyHeight
		end
	end

	function Function.BreastPhysics(ObjectInstance, Character, Extra, Data)
		if PlayerData[Data].BodyPartPhysics and not PlayerData[Data].UVToggle then
			local Torso = Character:FindFirstChild("Torso")
			if Torso then
				Function.SpringCreate(
					ObjectInstance, 
					Torso, 
					Vector3.new(1,1,1) * 5, 
					Vector3.new(0,0,0), 
					10, 
					0.2, 
					{
						X = "Y",
						Y = "Z",
						Z = "X",
					},
					{
						X = 0,
						Y = 0,
						Z = 0
					},
					{
						X = "Y",
						Y = "Z",
						Z = "X",
					},
					{
						X = 5,
						Y = -5,
						Z = 5
					},
					Data
				)
			end
		end
	end

	function Function.BreastUVPhysics(ObjectInstance, Character, Extra, Data)
		if PlayerData[Data].BodyPartPhysics and PlayerData[Data].UVToggle then
			local Torso = Character:FindFirstChild("Torso")
			if Torso then
				Function.SpringCreate(
					ObjectInstance, 
					Torso, 
					Vector3.new(1,1,1) * 3.2, 
					Vector3.new(0,0,0), 
					7.5, 
					0.35, 
					{
						X = "Y",
						Y = "Z",
						Z = "X",
					},
					{
						X = 0,
						Y = 0,
						Z = 0
					},
					{
						X = "Y",
						Y = "Z",
						Z = "Z",
					},
					{
						X = 5,
						Y = -5,
						Z = 5
					},
					Data
				)
			end
		end
	end

	function Function.ButtPhysics(ObjectInstance, Character, Extra, Data)
		if PlayerData[Data].BodyPartPhysics then
			local Torso = Character:FindFirstChild("Torso")
			if Torso then
				local Position = {
					X = 0.5/100,
					Y = 0.5/95,
					Z = 0.5/100
				}	
				local Rotation = {
					X = 2.5,
					Y = -5,
					Z = -2
				}

				Function.SpringCreate(
					ObjectInstance, 
					Torso, 
					Vector3.new(1,1,1) * 5, 
					Vector3.new(0,0,0), 
					15, 
					0.065, 
					{
						X = "X",
						Y = "Y",
						Z = "Z",
					},
					Position,
					{
						X = "Z",
						Y = "Y",
						Z = "X",
					},
					Rotation,
					Data,
					true
				)
			end
		end
	end

	function Function.PlayerDataAdd(Name)
		if not PlayerData[Name] then
			PlayerData[Name] = Function.PlayerDataDefault()
		end
	end

	function Function.Weld(PartConfig, Character,Extra,Data)
		task.spawn(function()
			local INSTANCE = PartConfig["Instance"]
			local NAME = PartConfig["Name"]
			local CFRAME = PartConfig["Joint"]["CFrame"]
			local CFRAME1 = PartConfig["Joint"]["CFrame1"]

			local TRANSPARENCY = PartConfig["Transparency"]
			local MATERIAL = PartConfig["Material"]
			local COLOR = PartConfig["Color"]

			local PARENT = PartConfig["Parent"]
			local FUNCTION = PartConfig["Function"]

			local SCALE = PartConfig["Scale"]
			local SIZE = PartConfig["Size"]
			local ADJUSTSCALE = PartConfig["AdjustScale"]

			local MESHID = PartConfig["MeshId"]
			local TEXTUREID = PartConfig["TextureId"]

			local SHAPE = PartConfig["Shape"]

			local PHYSICS = PartConfig["Physics"]
			local EXTRA = PartConfig["Extra"]

			if PARENT[1] == nil then
				PARENT[1] = "躯干"
			end
			local BodyPart = Character.Morph:FindFirstChild(PARENT[1])
			if BodyPartSize[BodyPart] == nil then
				BodyPart = Character.Torso
			end
			if BodyPart then
				local XMultiply, YMultiply, ZMultiply = Function.MultiplyCalculate(BodyPart.Size, BodyPartSize[BodyPart.Name])
				local ObjectInstance
				local Parent = Character.Morph
				local Scale = 1

				for Index = 1, #PARENT do
					if Parent == nil then break end
					Parent = Parent:FindFirstChild(PARENT[Index])
				end

				if Parent == nil then
					if not PlayerData[Data].deferredWelds[PARENT[#PARENT]] then
						PlayerData[Data].deferredWelds[PARENT[#PARENT]] = {PartConfig}
					else
						table.insert(PlayerData[Data].deferredWelds[PARENT[#PARENT]], PartConfig)
					end
					return
				end

				if SCALE then
					local scale = Function.TabletoVector(SIZE)
					if PlayerData[Data][SCALE] >= 1 then
						Scale = 1 + ((PlayerData[Data][SCALE] - 1) / 5)
					else
						Scale = 1 + ((PlayerData[Data][SCALE] - 1) / 10)
					end
					if PlayerData[Data][SCALE] == 1 then Scale = 1 end

					if ADJUSTSCALE == nil or ADJUSTSCALE ~= nil and table.find(ADJUSTSCALE, "Size") ~= nil then
						SIZE = Function.Vector3Multiply(scale, {X= Scale, Y = Scale, Z = Scale})
					end
					if ADJUSTSCALE == nil or ADJUSTSCALE ~= nil and table.find(ADJUSTSCALE, "CFrame1") ~= nil then
						CFRAME1 = Function.CFrameMultiply(Function.Table2CF(CFRAME1), {X= Scale, Y = Scale, Z = Scale})
					end
					if ADJUSTSCALE ~= nil and table.find(ADJUSTSCALE, "CFrame") ~= nil then
						CFRAME = Function.CFrameMultiply(Function.Table2CF(CFRAME), {X= Scale, Y = Scale, Z = Scale})
					end
				end

				if INSTANCE == "Mesh" then
					ObjectInstance = IS:CreateMeshPartAsync(MESHID, Enum.CollisionFidelity.Box, Enum.RenderFidelity.Performance)
					if TEXTUREID ~= nil then
						ObjectInstance.TextureID = TEXTUREID
					end
				end

				if INSTANCE == "Part" then
					local MeshConfig = PartConfig["Mesh"]
					ObjectInstance = Instance.new("Part")
					ObjectInstance.Shape = SHAPE

					if MeshConfig ~= nil then
						local Mesh = Instance.new("SpecialMesh",ObjectInstance)
						Mesh.Name = NAME..".Mesh"
						local scale = Function.TabletoVector(MeshConfig["Scale"])
						Mesh.Scale = scale
						Mesh.MeshId = MeshConfig["MeshId"]
						Mesh.MeshType = MeshConfig["MeshType"]
						Mesh.TextureId = MeshConfig["TextureId"]
						if MeshConfig["MeshType"] == Enum.MeshType.FileMesh then
							Mesh.Scale = Function.Vector3Multiply(scale, {X = XMultiply, Y = YMultiply, Z = ZMultiply})
							if SCALE then
								Mesh.Scale = Function.Vector3Multiply(Mesh.Scale, {X= Scale, Y = Scale, Z = Scale})
							end
						end
					end
				end

				if EXTRA ~= nil then
					for Name, Property in pairs(EXTRA) do
						local Instance = Instance.new("Decal",ObjectInstance)
						Instance.Name = Name
						Instance.Transparency = Property["Transparency"]
						Instance.ZIndex = Property["ZIndex"]
						Instance.Face = Property["Face"]
						Instance.Texture = Property["Texture"]
						Instance.Color3 = Function.DarkenColor(Character.Torso.Color,0.32)
					end
				end

				ObjectInstance.CanCollide = false
				ObjectInstance.CanQuery = false
				ObjectInstance.CanTouch = false
				ObjectInstance.Massless = true

				ObjectInstance.Name = NAME
				ObjectInstance.Transparency = TRANSPARENCY
				ObjectInstance.Material = MATERIAL

				local WeldInstance = Instance.new("Motor6D", ObjectInstance)
				WeldInstance.Name = NAME.." 焊接"

				local scale = Function.TabletoVector(SIZE)

				ObjectInstance.Parent = Parent

				ObjectInstance.Size = Function.Vector3Multiply(scale, {X = XMultiply, Y = YMultiply, Z = ZMultiply})

				WeldInstance.C0 = Function.CFrameMultiply(Function.Table2CF(CFRAME), {X = XMultiply, Y = YMultiply, Z = ZMultiply})
				WeldInstance.C1 = Function.CFrameMultiply(Function.Table2CF(CFRAME1), {X = XMultiply, Y = YMultiply, Z = ZMultiply})

				WeldInstance.Part0 = Parent
				WeldInstance.Part1 = ObjectInstance
				if PHYSICS and PHYSICS["PhysicsRotationOffset"] then
					ObjectInstance:SetAttribute("PhysicsRotationOffset",Function.TabletoString(PartConfig["Physics"]["PhysicsRotationOffset"]))
				end

				if COLOR ~= nil and COLOR ~= "Base" then
					ObjectInstance.Color = Function.DarkenColor(Character.Torso.Color,PlayerData[Data].colorConfig.Values["110, 110, 111"])
				else
					ObjectInstance.Color = Character.Torso.Color
				end

				if FUNCTION ~= "" then
					if typeof(FUNCTION) == "string" then
						Function[FUNCTION](ObjectInstance, Character, Extra, Data)
					elseif typeof(FUNCTION) == "table" then
						for i, v in pairs(FUNCTION) do
							if typeof(i) == "number" then
								Function[v](ObjectInstance, Character, Extra, Data)
							else
								Function[i](ObjectInstance, Character, Extra, Data,v)
							end
						end
					end
				end

				if Extra.UVToggle then
					-- 「闭合」容器始终透明度 1
					if NAME == "闭合" then
						ObjectInstance.Transparency = 1
					-- 阴道内部部件：UV 下隐藏
					elseif NAME:find("阴道") or NAME:find("阴唇") or NAME:find("阴蒂") or NAME:find("外阴") then
						ObjectInstance.Transparency = 1
					-- 左臀 / 右臀实体：UV 开时隐藏
					elseif NAME == "左臀" or NAME == "右臀" then
						ObjectInstance.Transparency = 1
					-- 左右臀 UV：UV 开时显示
					elseif NAME == "左臀UV" or NAME == "右臀UV" then
						ObjectInstance.Transparency = 0.02
					-- 左右臀皮肤：开启 UV → 0；关闭 UV → 1（初始默认 UV 开为 0）
					elseif NAME == "左臀皮肤" or NAME == "右臀皮肤" then
						ObjectInstance.Transparency = 0
					-- 其他带「皮肤」的显示
					elseif NAME:find("皮肤") then
						ObjectInstance.Transparency = 0
					end
					-- 乳头保持可见
					if NAME:find("乳头") then
						ObjectInstance.Transparency = 0
					end
					if PartConfig["UV"] ~= nil and PartConfig["UV"] == false then
						ObjectInstance.Transparency = 1
					end
					Function.ApplyUV(ObjectInstance, Character, Extra, Data)
				end

				PlayerData[Data].CurrentPartList.Organ[ObjectInstance.Name] = ObjectInstance
				PlayerData[Data].CurrentPartList.RealtimeUpdateList.Mesh[ObjectInstance] = {Size = SIZE, CFrame = WeldInstance.C0, CFrame1 = WeldInstance.C1, Base = BodyPart, Weld = WeldInstance}

				if PlayerData[Data].deferredWelds[NAME] then
					for index,object in pairs(PlayerData[Data].deferredWelds[NAME]) do
						Function.Weld(object,Character,Extra,Data)
						PlayerData[Data].deferredWelds[NAME][index] = nil
					end
				end

				return ObjectInstance
			end
		end)
	end

	function Function.ParseCharacter(Character, Data)
		if Character then
			for i,v in pairs(Character:GetChildren()) do
				if not v:IsA("BasePart") then continue end
				if v.Name == "Head" then continue end
				v.Transparency = 1
			end

			for Name,BodyPart in pairs(R6Map) do
				if Character:FindFirstChild(Name) then continue end
				local Part = Instance.new("Part", Character)
				Part.Size = BodyPart["Size"]
				Part.Name = Name
				Part.Transparency = 0
				Part.CanCollide = false
				Part.CanQuery = false
				Part.CanTouch = false
				Part.Massless = true
				Part.Color = Character.Head.Color
				local Mesh = Instance.new("SpecialMesh",Part)
				Mesh.MeshId = "rbxassetid://12221758"

				if Name ~= "Torso" then
					Mesh.Scale = Vector3.new(0.5,1,1)
				end
				table.insert(PlayerData[Data].CurrentPartList.Organ,Part)
			end
		end
	end

	function Function.CharacterReset(Character, Data)
		if Character == nil then return end
	 
		local PartList = PlayerData[Data].CurrentPartList

		for i,v in pairs(PartList.Organ) do
			v:Destroy()
		end

		for i,v in pairs(PartList.Accessory) do
			v:Destroy()
		end

		for i,v in pairs(PartList.Clothes) do
			v:Destroy()
		end

		PlayerData[Data].CurrentPartList = Function.PlayerDataDefault().CurrentPartList

		for i,v:BasePart in pairs(Character:GetChildren()) do
			local Limbs = {"Torso","Head","Right Arm","Right Leg","Left Arm","Left Leg"}
			if v:IsA("BasePart") and table.find(Limbs,v.Name) ~= nil then
				v.Transparency = 0
			end
			if v.Name == "Morph" then
				v:Destroy()
			end
		end
		for i,v in pairs(Character.PrimaryPart:GetChildren()) do
			if v:IsA("Clothing") then
				v.Parent = Character
			end
		end
	end

	function Function.CharacterExecute(Character, Data)
		task.spawn(function()
			if Character then
				Function.PlayerDataAdd(Data)
				Function.CharacterReset(Character,Data)

				local DataConfig = PlayerData[Data]

				local Humanoid = Character:FindFirstChildOfClass("Humanoid")
				if not Humanoid then return end
				if Humanoid.RigType ~= Enum.HumanoidRigType.R6 then
					return
				end

				local Extra = {
					Shirt = Character:FindFirstChildOfClass("Shirt"),
					Pants = Character:FindFirstChildOfClass("Pants"),
					TShirt = Character:FindFirstChildOfClass("ShirtGraphic"),
					UVToggle = DataConfig.UVToggle
				}
				
				local SelectedMorph = DataConfig.SelectedMorph
				
				if SelectedMorph.NoUV == true then
					Extra["UVToggle"] = false
				end
		
				if not Extra.UVToggle then
					for i,v in pairs(Extra) do
						if typeof(v) == "Instance" and v:IsA("Clothing") then
							v.Parent = Character.PrimaryPart
						end
					end
				end

				local PartListData = DataConfig.PartList

				local Morph

				local function createContainer(Name)
					local Container = Instance.new("Part",Morph)
					Container.Name = Name
					Container.Size = Vector3.new(2, 2, 1)
					Container.Transparency = 1
					Container.CanCollide = false
					Container.Massless = true
					return Container
				end
				local function createWeld(Part)
					local Weld = Instance.new("Weld")
					Weld.Parent = Part
					Weld.Name = Part.Name.."_焊接"
					return Weld
				end

				local function createLimbs()
					Morph = Instance.new("Model",Character)
					Morph.Name = "Morph"

					-- 中文容器名
					local M_Torso = createContainer("躯干")
					M_Torso.Size = Vector3.new(2, 2, 1)
					local M_RL = createContainer("右腿")
					M_RL.Size = Vector3.new(1, 2, 1)
					local M_LL = createContainer("左腿")
					M_LL.Size = Vector3.new(1, 2, 1)
					local M_RA = createContainer("右臂")
					M_RA.Size = Vector3.new(1, 2, 1)
					local M_LA = createContainer("左臂")
					M_LA.Size = Vector3.new(1, 2, 1)

					table.insert(DataConfig.CurrentPartList.Organ,Morph)
					for _, i in pairs(Morph:GetChildren()) do
						i.CanCollide = false
						i.Massless = true
						local Weld = createWeld(i)
						-- 焊接到原角色的英文部件
						if i.Name == "躯干" then
							Weld.Part0 = Character.Torso
						elseif i.Name == "右腿" then
							Weld.Part0 = Character["Right Leg"]
						elseif i.Name == "左腿" then
							Weld.Part0 = Character["Left Leg"]
						elseif i.Name == "右臂" then
							Weld.Part0 = Character["Right Arm"]
						elseif i.Name == "左臂" then
							Weld.Part0 = Character["Left Arm"]
						end
						Weld.Part1 = i
						i.Color = Character.Torso.Color
					end

					-- 隐藏原角色被替换的身体部件（躯干 + 双腿）
					Character.Torso.Transparency = 1
					if Character:FindFirstChild("Left Leg") then
						Character["Left Leg"].Transparency = 1
					end
					if Character:FindFirstChild("Right Leg") then
						Character["Right Leg"].Transparency = 1
					end
					
					for _, object in pairs(SelectedMorph.Limbs) do
						Function.Weld(object, Character,Extra, Data)
					end
				end

				createLimbs()

				pcall(function()
					for name, object in pairs(SelectedMorph.Main) do
						Function.Weld(object, Character,Extra, Data)
					end	
				end)

				pcall(function()
					for name, object in pairs(SelectedMorph.Vaginas) do
						local VModel = createContainer("闭合")
						VModel.Color = Character.Torso.Color
						local Weld = createWeld(VModel)
						Weld.Part0 = Morph["躯干"]
						Weld.Part1 = VModel

						for _, OBJECT in pairs(object) do
							Function.Weld(OBJECT, Character,Extra, Data)
						end
					end
				end)

				pcall(function()
					for name, object in pairs(SelectedMorph.Breasts) do
						object["Scale"] = "BreastsScale"
						Function.Weld(object, Character,Extra, Data)
					end
				end)
				pcall(function()
					for name, object in pairs(SelectedMorph.Butts) do
						object["Scale"] = "ButtsScale"
						Function.Weld(object, Character,Extra, Data)
					end
				end)
			end
		end)
	end

	-- 等待角色身体部件加载完成再应用变形（重置/换模型后也会走这里）
	local function applyMorphWhenReady(character)
		if not character then return end
		local humanoid = character:WaitForChild("Humanoid", 10)
		if not humanoid then return end
		if humanoid.RigType ~= Enum.HumanoidRigType.R6 then
			return -- 仅支持 R6，换模型后若仍是 R6 会自动适配
		end
		character:WaitForChild("Torso", 5)
		character:WaitForChild("HumanoidRootPart", 5)
		-- 等衣服、配件等加载
		task.wait(0.5)
		Function.PlayerDataAdd(character.Name)
		-- CharacterExecute 会按当前 PlayerData 里的 UVToggle 状态生成，并适配当前角色体型
		Function.CharacterExecute(character, character.Name)
	end

	local ExecutePlayer = Players:FindFirstChild(SelectPlayer) or Player
	if ExecutePlayer then
		if ExecutePlayer.Character then
			task.spawn(function()
				applyMorphWhenReady(ExecutePlayer.Character)
			end)
		end
		-- 重置、重生、换模型后自动重新加上变形
		ExecutePlayer.CharacterAdded:Connect(function(character)
			task.spawn(function()
				applyMorphWhenReady(character)
			end)
		end)
	end

	-- 持续强制隐藏原躯干/腿：如果又显示了就改回透明
	local BodyHideConnect = RunService.Heartbeat:Connect(function()
		local character = Player.Character
		if not character then return end
		if not character:FindFirstChild("Morph") then return end
		local torso = character:FindFirstChild("Torso")
		if torso and torso.Transparency < 1 then
			torso.Transparency = 1
		end
		local leftLeg = character:FindFirstChild("Left Leg")
		if leftLeg and leftLeg.Transparency < 1 then
			leftLeg.Transparency = 1
		end
		local rightLeg = character:FindFirstChild("Right Leg")
		if rightLeg and rightLeg.Transparency < 1 then
			rightLeg.Transparency = 1
		end
	end)

	local RenderConnect = RunService.RenderStepped:Connect(function()
		for PlayerName, DataList in pairs(PlayerData) do
			for Part, Property in pairs(DataList.CurrentPartList.RealtimeUpdateList.Mesh) do
				task.spawn(function()
					local Base = Property.Base
					local CFRAME = Property.CFrame
					local CFRAME1 = Property.CFrame1
					local SIZE = Property.Size
					local Weld = Property.Weld

					local XMultiply, YMultiply, ZMultiply = Function.MultiplyCalculate(Base.Size, BodyPartSize[Base.Name])
					local CCFRAME = CFrame.new(CFRAME.Position.x * XMultiply, CFRAME.Position.y * YMultiply, CFRAME.Position.z * ZMultiply) * CFRAME.Rotation
					local CCFRAME1 = CFrame.new(CFRAME1.Position.x * XMultiply, CFRAME1.Position.y * YMultiply, CFRAME1.Position.z * ZMultiply) * CFRAME1.Rotation

					if PlayerData[PlayerName].CurrentPartList.BodyPartPhysics[Part] == nil then
						Part.Size = Vector3.new(SIZE.x * XMultiply, SIZE.y * YMultiply, SIZE.z * ZMultiply)
						Weld.C0 = CCFRAME
						Weld.C1 = CCFRAME1
					else
						PlayerData[PlayerName].CurrentPartList.BodyPartPhysics[Part].CF = CCFRAME
						PlayerData[PlayerName].CurrentPartList.BodyPartPhysics[Part].CF1 = CCFRAME1
					end
				end)
			end
		end
	end)

	local PhysicsConnect = RunService.Stepped:Connect(function(t,d)
		for PlayerName, DataList in pairs(PlayerData) do
			for Part, Property in pairs(DataList.CurrentPartList.BodyPartPhysics) do
				task.spawn(function()
					if Function.FallenPartCheck(Part) then
						DataList.CurrentPartList.BodyPartPhysics[Part] = nil
						return
					end

					local Character = Player.Character

					if Character then
						local Base = Property.Base
						local Camera = game.Workspace.CurrentCamera

						local CurrentCFrame = Base.CFrame
						local _, withinScreenBounds = Camera:WorldToScreenPoint(Base.Position)
						if (Camera.CFrame.Position - Base.Position).Magnitude < 300 and withinScreenBounds then
							local Weld = Property.Weld
							local CF = Property.CF
							local CF1 = Property.CF1
							local Spring = Property.Spring
							local OriginCFrame = Property.OriginCFrame
							local PositionOffset = Property.PositionOffset
							local RotationOffset = Property.RotationOffset
							local Position = Property.Position
							local Rotation = Property.Rotation

							local OriginPosition = OriginCFrame.Position
							local CurrentPosition = CurrentCFrame.Position
							local PositionDistance = (OriginPosition - CurrentPosition)

							local OriginLookVector = OriginCFrame.LookVector
							local CurrentLookVector = CurrentCFrame.LookVector
							local LookVectorDistance = (OriginLookVector - CurrentLookVector)
							local LookVectorAxis = Vector3.new(LookVectorDistance.X, LookVectorDistance.Y, 0)

							Spring:TimeSkip(d)
							Spring:Impulse(PositionDistance + LookVectorAxis, 0, 0)

							local NoiseBuffer = Vector3.new(0.0015,0.0015,0.0015)

							local NoiseCheckX,NoiseCheckY,NoiseCheckZ = Function.CompareVector3(Spring.Velocity,NoiseBuffer)

							if NoiseCheckX == true and NoiseCheckY == true and NoiseCheckZ == true then
								return
							end

							local PositionList = {
								X = 0,
								Y = 0,
								Z = 0
							}

							local RotationList = {
								X = 0,
								Y = 0,
								Z = 0
							}
							for From, To in pairs(PositionOffset) do
								PositionList[From] = (Position[To] * Spring.Velocity[To]) * PositionPhysicsMultiply
							end

							for From, To in pairs(RotationOffset) do
								RotationList[From] = (math.rad(Rotation[To] * (Random.new():NextNumber(1, 1.01)* Spring.Velocity[To]))) * RotationPhysicsMultiply 
							end

							local scaleVector = Vector3.new(1,1,1)

							if Property.Scale ~= nil and Property.Scale then
								scaleVector = Vector3.new(
									math.clamp(1+ RotationList.X/4,0.8,1.1),
									math.clamp(1+ RotationList.Y/4,0.8,1.1),
									math.clamp(1+ RotationList.Z/4,0.8,1.1)
								)

								task.spawn(function()		
									Part.Size = Property.Size * scaleVector
									local mesh = Part:FindFirstChildOfClass("SpecialMesh")
									if mesh then
										mesh.Scale = Property.Size * scaleVector
									end
								end)
							end

							Weld.C0 = CF *
								Function.CFrameMultiply(
									CFrame.new(
										PositionList.X,
										PositionList.Y,
										PositionList.Z
									),
									{ X = scaleVector.X, Y = scaleVector.Y, Z = scaleVector.Z }
								) *
								CFrame.Angles(
									RotationList.X,
									RotationList.Y,
									-RotationList.Z
								)
						end

						PlayerData[PlayerName].CurrentPartList.BodyPartPhysics[Part].OriginCFrame = CurrentCFrame 
					end
				end)
			end
		end
	end)

	-- 切换 UV 模式：只切换显示/隐藏，不删除重建
	function Function.ToggleUVMode(Character, Data)
		if not Character or not Character:FindFirstChild("Morph") then return end
		local DataConfig = PlayerData[Data]
		if not DataConfig then return end

		local uvOn = DataConfig.UVToggle
		local Morph = Character.Morph

		local function setTrans(inst, t)
			if inst and inst:IsA("BasePart") then
				inst.Transparency = t
			end
		end

		local function walk(parent, fn)
			if not parent then return end
			for _, child in ipairs(parent:GetDescendants()) do
				fn(child)
			end
			fn(parent)
		end

		walk(Morph, function(obj)
			if not obj:IsA("BasePart") then return end
			local name = obj.Name

			-- 「闭合」容器本身始终透明度 1，只改它里面的子部件
			if name == "闭合" then
				setTrans(obj, 1)
				return
			end

			-- 阴道内部部件：UV 开 → 隐藏；UV 关 → 显示
			if name:find("阴道") or name:find("阴唇") or name:find("阴蒂") or name:find("外阴") then
				setTrans(obj, uvOn and 1 or 0)
				return
			end

			-- 左臀 / 右臀（实体）：只在关闭 UV 时显示
			if name == "左臀" or name == "右臀" then
				setTrans(obj, uvOn and 1 or 0)
				return
			end

			-- 左右臀 UV：只在开启 UV 时显示
			if name == "左臀UV" or name == "右臀UV" then
				setTrans(obj, uvOn and 0.02 or 1)
				return
			end
			-- 左右臀皮肤：开启 UV → 透明度 0；关闭 UV → 透明度 1
			if name == "左臀皮肤" or name == "右臀皮肤" then
				setTrans(obj, uvOn and 0 or 1)
				return
			end

			-- 其他 UV / 贴图层：UV 开 → 显示；UV 关 → 隐藏
			if name:find("UV") or name:find("贴图") or name:find("皮肤") then
				if name == "上衣贴图" or name == "裤子贴图" then
					local hasShirt = Character:FindFirstChildOfClass("Shirt") or (Character.PrimaryPart and Character.PrimaryPart:FindFirstChildOfClass("Shirt"))
					local hasPants = Character:FindFirstChildOfClass("Pants") or (Character.PrimaryPart and Character.PrimaryPart:FindFirstChildOfClass("Pants"))
					if uvOn then
						if name == "上衣贴图" then
							setTrans(obj, ((not hasShirt) and hasPants) and 1 or 0.02)
						else
							setTrans(obj, ((not hasPants) and hasShirt) and 1 or 0.02)
						end
					else
						setTrans(obj, 1)
					end
				else
					setTrans(obj, uvOn and 0.02 or 1)
				end
				return
			end

			-- 乳头始终显示
			if name:find("乳头") then
				setTrans(obj, 0)
			end
		end)

		-- 处理玩家衣服：UV 开 → 显示衣服；UV 关 → 把衣服藏到 PrimaryPart
		local function moveClothing(show)
			local shirt = Character:FindFirstChildOfClass("Shirt") or (Character.PrimaryPart and Character.PrimaryPart:FindFirstChildOfClass("Shirt"))
			local pants = Character:FindFirstChildOfClass("Pants") or (Character.PrimaryPart and Character.PrimaryPart:FindFirstChildOfClass("Pants"))
			local tshirt = Character:FindFirstChildOfClass("ShirtGraphic") or (Character.PrimaryPart and Character.PrimaryPart:FindFirstChildOfClass("ShirtGraphic"))
			if show then
				if shirt then shirt.Parent = Character end
				if pants then pants.Parent = Character end
				if tshirt then tshirt.Parent = Character end
			else
				if Character.PrimaryPart then
					if shirt then shirt.Parent = Character.PrimaryPart end
					if pants then pants.Parent = Character.PrimaryPart end
					if tshirt then tshirt.Parent = Character.PrimaryPart end
				end
			end
		end
		moveClothing(uvOn)

		-- 同步更新 Areola 等贴花：UV 关时可以保留，UV 开时也保留（之前需求）
	end

	-- 统一切换 UV（C 键和按钮共用）
	local function doToggleUV()
		local name = Player.Name
		if not PlayerData[name] then
			Function.PlayerDataAdd(name)
		end
		PlayerData[name].UVToggle = not PlayerData[name].UVToggle
		Function.ToggleUVMode(Player.Character, name)
	end

	-- C 键切换（保留）
	game:GetService("UserInputService").InputBegan:Connect(function(input,gpe)
		if not gpe then
			if input.KeyCode == Enum.KeyCode.C then
				doToggleUV()
			end
		end
	end)

	-- 手机端按钮：加入 CoreGui，屏幕左侧中间（仅 R6 显示）
	local function createUVButton()
		local CoreGui = game:GetService("CoreGui")
		local UserInputService = game:GetService("UserInputService")

		local old = CoreGui:FindFirstChild("ClemonUVToggleGui")
		if old then old:Destroy() end

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "ClemonUVToggleGui"
		screenGui.ResetOnSpawn = false
		screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		screenGui.DisplayOrder = 1 -- 层级 1
		screenGui.IgnoreGuiInset = false -- 默认屏幕边距
		screenGui.Parent = CoreGui

		local button = Instance.new("ImageButton")
		button.Name = "UVToggleButton"
		button.Size = UDim2.new(0, 50, 0, 50)
		-- 锚点 0.5,0.5，位置仍在屏幕左中间
		button.AnchorPoint = Vector2.new(0.5, 0.5)
		button.Position = UDim2.new(0, 37, 0.5, 0)
		button.BackgroundTransparency = 1
		button.BorderSizePixel = 0
		button.Image = "rbxassetid://116284722028443"
		button.PressedImage = "rbxassetid://106642259065903"
		button.ScaleType = Enum.ScaleType.Fit
		button.Active = true
		button.Visible = false -- 默认隐藏，确认 R6 后再显示
		button.Parent = screenGui

		local DRAG_THRESHOLD = 12
		local KEEP_IN_SCREEN = false -- 可随意拖动，不粘屏幕边缘

		local dragging = false
		local dragInput = nil
		local dragStart = nil
		local startPos = nil
		local totalDrag = 0
		local startAbsolutePos = nil

		local function normalizeToOffset(gui)
			-- 兼容 AnchorPoint 0.5：AbsolutePosition 是左上角，Position 要写成中心点
			local abs = gui.AbsolutePosition
			local size = gui.AbsoluteSize
			local ap = gui.AnchorPoint
			gui.Position = UDim2.fromOffset(abs.X + size.X * ap.X, abs.Y + size.Y * ap.Y)
		end

		local function getScreenBounds(gui)
			local parentGui = gui:FindFirstAncestorOfClass("ScreenGui")
				or gui:FindFirstAncestorOfClass("SurfaceGui")
			if not parentGui then
				return nil
			end
			return parentGui.AbsoluteSize
		end

		local function computeNewPosition(delta)
			local newX = startPos.X.Offset + delta.X
			local newY = startPos.Y.Offset + delta.Y

			if KEEP_IN_SCREEN then
				local screen = getScreenBounds(button)
				if screen then
					local absSize = button.AbsoluteSize
					local ap = button.AnchorPoint
					-- 按锚点把中心坐标限制在屏幕内
					local minX = absSize.X * ap.X
					local maxX = screen.X - absSize.X * (1 - ap.X)
					local minY = absSize.Y * ap.Y
					local maxY = screen.Y - absSize.Y * (1 - ap.Y)
					newX = math.clamp(newX, minX, math.max(minX, maxX))
					newY = math.clamp(newY, minY, math.max(minY, maxY))
				end
			end

			return UDim2.new(0, newX, 0, newY)
		end

		local function finishDrag(input, isCancel)
			if not dragging then return end
			if input and input ~= dragInput then return end

			local wasClick = (not isCancel) and totalDrag < DRAG_THRESHOLD

			dragging = false
			dragInput = nil
			dragStart = nil
			startPos = nil
			startAbsolutePos = nil

			if wasClick and button.Visible then
				doToggleUV()
			end
		end

		local function updateDrag(input)
			if not dragging or input ~= dragInput then return end
			if not dragStart or not startPos then return end

			local delta = input.Position - dragStart
			totalDrag = math.max(totalDrag, delta.Magnitude)
			button.Position = computeNewPosition(delta)
		end

		button.InputBegan:Connect(function(input)
			if not button.Visible then return end
			if dragging then return end

			local t = input.UserInputType
			if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
				normalizeToOffset(button)
				dragging = true
				dragInput = input
				dragStart = input.Position
				startPos = button.Position
				startAbsolutePos = button.AbsolutePosition
				totalDrag = 0
			end
		end)

		UserInputService.InputChanged:Connect(function(input)
			if not dragging then return end
			if input ~= dragInput then return end

			local t = input.UserInputType
			if t == Enum.UserInputType.MouseMovement or t == Enum.UserInputType.Touch then
				updateDrag(input)
			end
		end)

		UserInputService.InputEnded:Connect(function(input)
			if not dragging then return end
			if input ~= dragInput then return end

			local t = input.UserInputType
			if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
				finishDrag(input, false)
			end
		end)

		UserInputService.WindowFocusReleased:Connect(function()
			if dragging then
				finishDrag(dragInput, true)
			end
		end)

		button:GetPropertyChangedSignal("Visible"):Connect(function()
			if not button.Visible and dragging then
				finishDrag(dragInput, true)
			end
		end)

		button.AncestryChanged:Connect(function()
			if not button:IsDescendantOf(game) and dragging then
				finishDrag(dragInput, true)
			end
		end)

		-- 仅 R6 显示按钮
		local function updateButtonVisibility(character)
			button.Visible = false
			if not character then return end
			local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 5)
			if humanoid and humanoid.RigType == Enum.HumanoidRigType.R6 then
				button.Visible = true
			else
				button.Visible = false
			end
		end

		if Player.Character then
			task.spawn(function()
				updateButtonVisibility(Player.Character)
			end)
		end
		Player.CharacterAdded:Connect(function(character)
			task.spawn(function()
				updateButtonVisibility(character)
			end)
		end)
		Player.CharacterRemoving:Connect(function()
			button.Visible = false
		end)

		return screenGui
	end

	createUVButton()
end

task.wait(1)
run(Players.LocalPlayer)
