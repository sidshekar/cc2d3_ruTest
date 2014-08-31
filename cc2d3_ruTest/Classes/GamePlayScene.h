//
//  GamePlayScene.h
//  cc2d3_ruTest
//
//  Created by siddharth shekar on 8/31/14.
//  Copyright (c) 2014 siddharth shekar. All rights reserved.
//

#import "CCScene.h"
#import "cocos2d.h"
#import "cocos2d-ui.h"

@interface GamePlayScene : CCScene

+(GamePlayScene*) scene;
-(id)init;

@property(nonatomic, strong) NSMutableArray* images;


@end
