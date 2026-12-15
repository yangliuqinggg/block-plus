#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#import <dlfcn.h>

static BOOL qinggg_menu_visible = YES;
static UIWindow *qinggg_window = nil;
static UIView *qinggg_menu_view = nil;

static BOOL hack_no_ads = YES;
static BOOL hack_instant_reward = YES;
static BOOL hack_anti_cheat = YES;
static BOOL hack_infinite_revive = YES;
static BOOL hack_auto_revive = YES;
static BOOL hack_multiplier_enabled = NO;
static float hack_score_multiplier = 10.0f;
static BOOL hack_infinite_combo = YES;
static BOOL hack_clear_bonus = YES;
static BOOL hack_block_1x1 = NO;
static BOOL hack_easy_blocks = NO;
static BOOL hack_assistant = NO;
static BOOL hack_no_delay = YES;
static BOOL hack_game_speed_enabled = NO;
static float hack_game_speed = 2.0f;
static BOOL hack_high_fps = YES;

@interface QingggMenuController : UIViewController <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UIView *contentView;
@property (nonatomic, strong) UISegmentedControl *tabSelector;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, assign) NSInteger currentTab;
@end

@implementation QingggMenuController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.85];
    
    self.contentView = [[UIView alloc] initWithFrame:CGRectMake(20, 40, self.view.bounds.size.width - 40, self.view.bounds.size.height - 80)];
    self.contentView.backgroundColor = [UIColor colorWithRed:0.08 green:0.12 blue:0.18 alpha:0.95];
    self.contentView.layer.cornerRadius = 16.0f;
    self.contentView.layer.borderWidth = 1.5f;
    self.contentView.layer.borderColor = [UIColor cyanColor].CGColor;
    self.contentView.clipsToBounds = YES;
    [self.view addSubview:self.contentView];
    
    UILabel *titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(15, 12, self.contentView.bounds.size.width - 60, 30)];
    titleLabel.text = @"⚡ QINGGG HACK - BLOCK+ ⚡";
    titleLabel.textColor = [UIColor cyanColor];
    titleLabel.font = [UIFont boldSystemFontOfSize:18];
    [self.contentView addSubview:titleLabel];
    
    UIButton *closeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    closeBtn.frame = CGRectMake(self.contentView.bounds.size.width - 45, 12, 30, 30);
    [closeBtn setTitle:@"✕" forState:UIControlStateNormal];
    [closeBtn setTitleColor:[UIColor redColor] forState:UIControlStateNormal];
    [closeBtn addTarget:self action:@selector(closeMenu) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:closeBtn];
    
    NSArray *tabs = @[@"Điểm & Combo", @"Bàn & Khối", @"Hồi Sinh", @"QC & Skin", @"Hệ Thống"];
    self.tabSelector = [[UISegmentedControl alloc] initWithItems:tabs];
    self.tabSelector.frame = CGRectMake(15, 50, self.contentView.bounds.size.width - 30, 32];
    self.tabSelector.selectedSegmentIndex = 0;
    [self.tabSelector addTarget:self action:@selector(tabChanged:) forControlEvents:UIControlEventValueChanged];
    [self.contentView addSubview:self.tabSelector];
    
    self.tableView = [[UITableView alloc] initWithFrame:CGRectMake(15, 90, self.contentView.bounds.size.width - 30, self.contentView.bounds.size.height - 105) style:UITableViewStyleGrouped];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.backgroundColor = [UIColor clearColor];
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleSingleLine;
    [self.contentView addSubview:self.tableView];
}

- (void)closeMenu {
    qinggg_menu_visible = NO;
    [qinggg_menu_view setHidden:YES];
}

- (void)tabChanged:(UISegmentedControl *)sender {
    self.currentTab = sender.selectedSegmentIndex;
    [self.tableView reloadData];
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    switch (self.currentTab) {
        case 0: return 5;
        case 1: return 7;
        case 2: return 6;
        case 3: return 5;
        case 4: return 4;
        default: return 0;
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *CellIdentifier = @"QingggCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:CellIdentifier];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:CellIdentifier];
        cell.backgroundColor = [UIColor colorWithRed:0.12 green:0.16 blue:0.22 alpha:1.0];
        cell.textLabel.textColor = [UIColor whiteColor];
        cell.detailTextLabel.textColor = [UIColor lightGrayColor];
    }
    
    UISwitch *switchView = [[UISwitch alloc] init];
    [switchView addTarget:self action:@selector(switchChanged:) forControlEvents:UIControlEventValueChanged];
    
    if (self.currentTab == 0) {
        if (indexPath.row == 0) { cell.textLabel.text = @"Nhân Điểm Số (x10.0)"; switchView.on = hack_multiplier_enabled; switchView.tag = 100; }
        else if (indexPath.row == 1) { cell.textLabel.text = @"Chuỗi Combo Vô Hạn"; switchView.on = hack_infinite_combo; switchView.tag = 101; }
        else if (indexPath.row == 2) { cell.textLabel.text = @"Thưởng Dọn Sạch Bàn"; switchView.on = hack_clear_bonus; switchView.tag = 102; }
        else if (indexPath.row == 3) { cell.textLabel.text = @"Cộng Nhanh +10,000 Điểm"; cell.detailTextLabel.text = @"Cộng kỷ lục ngay"; cell.accessoryView = nil; return cell; }
        else if (indexPath.row == 4) { cell.textLabel.text = @"Cộng Nhanh +100,000 Điểm"; cell.detailTextLabel.text = @"Cộng kỷ lục lớn"; cell.accessoryView = nil; return cell; }
    } else if (self.currentTab == 1) {
        if (indexPath.row == 0) { cell.textLabel.text = @"Chỉ Ra Khối Vuông 1x1"; switchView.on = hack_block_1x1; switchView.tag = 103; }
        else if (indexPath.row == 1) { cell.textLabel.text = @"Chỉ Ra Khối Dễ (Nhỏ)"; switchView.on = hack_easy_blocks; switchView.tag = 104; }
        else if (indexPath.row == 2) { cell.textLabel.text = @"Trợ Lý Chọn Khối Xóa Hàng"; switchView.on = hack_assistant; switchView.tag = 105; }
        else if (indexPath.row == 3) { cell.textLabel.text = @"Đặt Khối Không Độ Trễ"; switchView.on = hack_no_delay; switchView.tag = 106; }
        else if (indexPath.row == 4) { cell.textLabel.text = @"Dọn Sạch Toàn Bộ Bàn 8x8"; cell.accessoryView = nil; return cell; }
        else if (indexPath.row == 5) { cell.textLabel.text = @"Xóa 4 Hàng Trên Bàn"; cell.accessoryView = nil; return cell; }
        else if (indexPath.row == 6) { cell.textLabel.text = @"Đổi Ngay 3 Khối Dưới Khay"; cell.accessoryView = nil; return cell; }
    } else if (self.currentTab == 2) {
        if (indexPath.row == 0) { cell.textLabel.text = @"Hồi Sinh Vô Hạn"; switchView.on = hack_infinite_revive; switchView.tag = 107; }
        else if (indexPath.row == 1) { cell.textLabel.text = @"Tự Động Hồi Sinh Miễn Phí"; switchView.on = hack_auto_revive; switchView.tag = 108; }
        else if (indexPath.row == 2) { cell.textLabel.text = @"Hệ Số Thu Thập Ngọc (x10)"; switchView.on = YES; switchView.tag = 109; }
        else if (indexPath.row == 3) { cell.textLabel.text = @"Hồi Sinh Ngay Lập Tức"; cell.accessoryView = nil; return cell; }
        else if (indexPath.row == 4) { cell.textLabel.text = @"Thắng Ngay Màn Adventure"; cell.accessoryView = nil; return cell; }
        else if (indexPath.row == 5) { cell.textLabel.text = @"Mở Khóa +10 Màn Adventure"; cell.accessoryView = nil; return cell; }
    } else if (self.currentTab == 3) {
        if (indexPath.row == 0) { cell.textLabel.text = @"Chặn 100% Quảng Cáo + VIP"; switchView.on = hack_no_ads; switchView.tag = 110; }
        else if (indexPath.row == 1) { cell.textLabel.text = @"Nhận Thưởng Video 0 Giây"; switchView.on = hack_instant_reward; switchView.tag = 111; }
        else if (indexPath.row == 2) { cell.textLabel.text = @"Chống Quét Điểm (Anti-Cheat)"; switchView.on = hack_anti_cheat; switchView.tag = 112; }
        else if (indexPath.row == 3) { cell.textLabel.text = @"Mở Khóa & Đổi Skin Tiếp Theo"; cell.accessoryView = nil; return cell; }
        else if (indexPath.row == 4) { cell.textLabel.text = @"Tăng Chuỗi Thắng Ngày +10"; cell.accessoryView = nil; return cell; }
    } else if (self.currentTab == 4) {
        if (indexPath.row == 0) { cell.textLabel.text = @"Tốc Độ Game (TimeScale x2.0)"; switchView.on = hack_game_speed_enabled; switchView.tag = 113; }
        else if (indexPath.row == 1) { cell.textLabel.text = @"Mở Khóa FPS Cao (144 FPS)"; switchView.on = hack_high_fps; switchView.tag = 114; }
        else if (indexPath.row == 2) { cell.textLabel.text = @"Tắt Rung Màn Hình (Shake)"; switchView.on = YES; switchView.tag = 115; }
        else if (indexPath.row == 3) { cell.textLabel.text = @"Khôi Phục Tất Cả Về Mặc Định"; cell.accessoryView = nil; return cell; }
    }
    
    cell.accessoryView = switchView;
    return cell;
}

- (void)switchChanged:(UISwitch *)sender {
    switch (sender.tag) {
        case 100: hack_multiplier_enabled = sender.isOn; break;
        case 101: hack_infinite_combo = sender.isOn; break;
        case 102: hack_clear_bonus = sender.isOn; break;
        case 103: hack_block_1x1 = sender.isOn; break;
        case 104: hack_easy_blocks = sender.isOn; break;
        case 105: hack_assistant = sender.isOn; break;
        case 106: hack_no_delay = sender.isOn; break;
        case 107: hack_infinite_revive = sender.isOn; break;
        case 108: hack_auto_revive = sender.isOn; break;
        case 110: hack_no_ads = sender.isOn; break;
        case 111: hack_instant_reward = sender.isOn; break;
        case 112: hack_anti_cheat = sender.isOn; break;
        case 113: hack_game_speed_enabled = sender.isOn; break;
        case 114: hack_high_fps = sender.isOn; break;
        default: break;
    }
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
}

@end

static void createQingggUI(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        if (qinggg_window) return;
        
        UIWindow *window = [[UIWindow alloc] initWithFrame:CGRectMake(20, 100, 60, 60)];
        window.windowLevel = UIWindowLevelAlert + 999;
        window.backgroundColor = [UIColor clearColor];
        window.hidden = NO;
        
        UIButton *floatBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        floatBtn.frame = CGRectMake(0, 0, 60, 60);
        [floatBtn setTitle:@"Q+" forState:UIControlStateNormal];
        [floatBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        floatBtn.titleLabel.font = [UIFont boldSystemFontOfSize:22];
        floatBtn.backgroundColor = [UIColor colorWithRed:0.0 green:0.8 blue:1.0 alpha:0.9];
        floatBtn.layer.cornerRadius = 30.0f;
        
        [window addSubview:floatBtn];
        qinggg_window = window;
    });
}

__attribute__((constructor)) static void qinggg_ctor(void) {
    NSLog(@"[QINGGG] block+ dylib loaded successfully!");
    createQingggUI();
}
