-- move clouds

local cloudMoveSpeed = 1.2

-- This is so that the clouds can loop
local cloudLeftPoint = -1850
local cloudRightPoint = 1250
local cloudMovement = 'left'

-- Either left or right!

-- set these to an X value!
function onCreate()
	addHaxeLibrary('FlxAngle', 'flixel.math');
end

function onCreatePost()
	theShaders();

    setObjectCamera("comboGroup", "camGame")
    setProperty('comboGroup.x', getProperty('comboGroup.x') + 625)
    setProperty('comboGroup.y', getProperty('comboGroup.y') + 105)
	setObjectOrder('comboGroup', getObjectOrder('dadGroup') + 1)
end

function onUpdate()
    setScrollFactor('gf', 1, 1);

    if cloudMovement == 'right' then
        setProperty('clouds.x', getProperty('clouds.x') + cloudMoveSpeed);
    else
        setProperty('clouds.x', getProperty('clouds.x') - cloudMoveSpeed);
    end
    cloudBarriers();
end

function cloudBarriers()
    if cloudMovement == 'right' then
        if getProperty('clouds.x') >= cloudRightPoint then
            setProperty('clouds.x', cloudLeftPoint);
        end
    else
        if getProperty('clouds.x') <= cloudLeftPoint then
            setProperty('clouds.x', cloudRightPoint);
        end
    end
end

function theShaders()
	if shadersEnabled == true then
		runHaxeCode([[
            import flixel.math.FlxAngle;
			function setShaderFrameInfo(objectName:String) {
				var object:FlxSprite;
				switch(objectName) {
					case 'boyfriend':
                    	object = game.boyfriend;
                	case 'dad':
                    	object = game.dad;
                	case 'gf':
                    	object = game.gf;
                	default:
                    	object = game.getLuaObject(objectName);
				}

				object.animation.callback = function(name:String, frameNumber:Int, frameIndex:Int)
            	{
					if (object.shader != null) {
						object.shader.setFloatArray('uFrameBounds', [object.frame.uv.x, object.frame.uv.y, object.frame.uv.width, object.frame.uv.height]);
                		object.shader.setFloat('angOffset', object.frame.angle * FlxAngle.TO_RAD);
					}
            	}
			}
        ]])

		initLuaShader('dropShadow')
        for i, object in ipairs({'boyfriend', 'dad', 'gf'}) do
            setSpriteShader(object, 'dropShadow')
    		setShaderFloat(object, 'hue', 0)
    		setShaderFloat(object, 'saturation', -10)
    		setShaderFloat(object, 'contrast', -15)
    		setShaderFloat(object, 'brightness', 0)
			
            setShaderFloat(object, 'ang', math.rad(90))
    		setShaderFloat(object, 'str', 1)
    		setShaderFloat(object, 'dist', 12)
    		setShaderFloat(object, 'thr', 0.1)

			setShaderFloat(object, 'AA_STAGES', 2)
			setShaderFloatArray(object, 'dropColor', {223 / 255, 239 / 255, 60 / 255})
			runHaxeFunction('setShaderFrameInfo', {object})

			local imageFile = stringSplit(getProperty(object..'.imageFile'), '/')
			if checkFileExists('images/characters/masks/'..imageFile[#imageFile]..'_mask.png') then
				setShaderSampler2D(object, 'altMask', 'characters/masks/'..imageFile[#imageFile]..'_mask')
				setShaderFloat(object, 'thr2', 1)
				setShaderBool(object, 'useMask', true)
			else
				setShaderBool(object, 'useMask', false)
			end

			if _G[object..'Name'] =='gf-tankmen' then
				setShaderFloat(object, 'thr2', 0.4)
			end

			if object == 'dad' then
				setShaderFloat(object, 'ang', math.rad(135))
    			setShaderFloat(object, 'thr', 0.3)
			end
		end
	end
end