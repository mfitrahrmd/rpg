using Godot;
using System;

public partial class Knight : CharacterBody2D
{
	[Export]
	public float Speed;

	public override void _Process(double delta)
	{
		var direction = Vector2.Zero;
		direction.X = Input.GetActionStrength("ui_right") - Input.GetActionStrength("ui_left");
		direction.Y = Input.GetActionStrength("ui_down") - Input.GetActionStrength("ui_up");

		Velocity = direction.Normalized() * Speed;
	}

	public override void _PhysicsProcess(double delta)
	{
		MoveAndSlide();
	}
}
