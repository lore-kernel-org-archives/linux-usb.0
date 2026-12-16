Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429507;
	b=W89NLJV5p4AMi3+avfvcuGK9tpGrvI2VczqlbHEYFlKnao5n9Rv3I4VfUuVYlDfFjWXV
	 HSxzR5iuhhbkFT6qc6ucdqNORwhNiD/BkjsBXPfxbSSiZwRhYFSeuA+cvRtoKOEelLSkY
	 RMtNDpQvBNjQuwvq3BjQNLANfnv3AgqsQpcDN5xhjWY675nL1vWWuljqHcPb8wQrsIDjm
	 lz8eS4+tz0epjVcEiaS3mjK7T+NQ8oUvseBKQm9r3EFZwhOm6wLCLy7UiLdshlPdVacnm
	 3Hzyhtz4TtwTHvl44TH6JPWyeCgUjo3nGOS2Ztfb3e7qQMuANQ8a9OgYX0onV/4bYqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429507;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=8FkRvOT7yr6Aae/1riuEv7dUthdhUVk0AzqP+5ZifeE=;
	b=tCq/2BNrhKwLvPUCj7AhEb3CJpcO2Ns6bP/BUzxIU+gmo4IZu78MWTz2FCa8+mkTtEcs
	 +BTLZBiPi23gKfD03pQaFlt5NCr09qbV5rXJ/Bxy3bK4AwQ9vRV6lkAE+85aHjmGcLjkP
	 o9U38Vvwt6+LujUUhyz1mFmS7N+DZ/bZ0iwbuE6jtDo1q4r8Hhs7Qu32QppfkU34RyGwf
	 L2Eqfl72+/chaBIg5cvlXA/YRhzVIhAbklj5oVGt9imWp9LAkKk/rKEjLMVFhBb9QISHC
	 390Uim4G+5UHIwtGRlZ0OCkTiNgu5NN0/FS4Q9KpO+LNE/hUAwTg7Ae2DAbSlUXC3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCA81606A329;
	Wed, 16 Dec 2026 13:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA81606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=8FkRvOT7yr6Aae/1riuEv7dUthdhUVk0Az
	qP+5ZifeE=; b=XCeW7qo2XCjpEBIxL+FAMnMPTzcKpMJ0Empw4fUvoyHgCFx7eX
	m8UBQ2kb9fxN9VWhU8GYXmGXDRuTld2MH9RkN0DHDijbX5ZMtCpdcIMPGMNCpmDD
	GOeMu0ADxiJ+TVUEXWyX1WrIY01dZGYUfbvaJ5SPBwHx9wRkT25XxqoSI=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:4410:75d:91ea:13f2:7a96:64c3])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAW3JLwmCJrzLxaAA--.3765S3;
	Wed, 16 Dec 2026 21:58:19 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: gregkh@linuxfoundation.org
Cc: nkapron@google.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com,
	vineet789thakran@gmail.com,
	tkdkei@outlook.jp,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH v4 1/2] usb: gadget: configfs: unbind before dropping strings
Date: Wed, 16 Dec 2026 21:58:04 +0800
Message-Id: <20261216135805.479819-2-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216135805.479819-1-26031212468@stu.xidian.edu.cn>
References: <20261215094111.20760-1-tkdkei@outlook.jp>
 <20261216135805.479819-1-26031212468@stu.xidian.edu.cn>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BLQMCkAW3JLwmCJrzLxaAA--.3765S3
X-Coremail-Antispam: 1UD129KBjvAXoWfCFWrtF4ftryxArW7JFWDurg_yoW5GryUZo
	WxX3Z8Xay8Gr10q348trs5GFW8Za1vkFW3tr1ruwn7ZFnava45Aa4jvw43ZayxXr13Gr40
	qr1SqFW7W3WrtF4Un29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUO-7AC8VAFwI0_Xr0_Wr1l1xkIjI8I6I8E6xAIw20EY4v20xva
	j40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7IE14v26r18M28IrcIa0x
	kI8VCY1x0267AKxVWUCVW8JwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84AC
	jcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM2
	8EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4U
	JwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErc
	IFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vEjI4l42xK82IYc2Ij64vIr41l4I8I3I0E
	4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGV
	WUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_
	Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rV
	WUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4U
	JbIYCTnIWIevJa73UjIFyTuYvjfUUD7aUUUUU
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUJEWshVODKMgABsY

usb_gstrings_attach() copies the string tables but keeps pointers to string
data owned by configfs. Removing a language or configuration string group
while the gadget is bound can therefore leave a later USB string-descriptor
request reading freed memory.

Keep device and configuration string data in fixed-size storage so an
attribute update does not replace a pointer retained by an attached string
table. Serialize in-place updates with USB setup, and reset cached string
pointers and assigned descriptor IDs during bind cleanup.

The gadget bind callback can run during dynamic UDC reprobe without holding
gi->lock. Protect the configuration, language, string, and function lists
with bind_lock so bind callbacks cannot race with configfs list updates.
Track active binding separately from udc_name, preserving automatic
rebinding after dynamic UDC removal. Unregister an actively bound gadget
before removing bind-visible entries, and unregister any remaining driver
before gadget_info is released.

Reported-by: syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=87802e8946bb3ca6c325
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 drivers/usb/gadget/configfs.c       | 265 +++++++++++++++++++++-------
 include/linux/usb/gadget_configfs.h |  54 ++++--
 2 files changed, 248 insertions(+), 71 deletions(-)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index cd574a6698..65cf1d0b3b 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -49,6 +49,8 @@ struct gadget_info {
 
 	struct usb_composite_driver composite;
 	struct usb_composite_dev cdev;
+	/* Serialize bind callbacks with configfs updates to their lists. */
+	struct mutex bind_lock;
 	bool use_os_desc;
 	char b_vendor_code;
 	char qw_sign[OS_STRING_QW_SIGN_LEN];
@@ -59,6 +61,8 @@ struct gadget_info {
 
 	spinlock_t spinlock;
 	bool unbind;
+	/* Protected by bind_lock and kept set through unbind cleanup. */
+	bool bound;
 };
 
 static inline struct gadget_info *to_gadget_info(struct config_item *item)
@@ -68,6 +72,7 @@ static inline struct gadget_info *to_gadget_info(struct config_item *item)
 
 struct config_usb_cfg {
 	struct config_group group;
+	struct gadget_info *gi;
 	struct config_group strings_group;
 	struct list_head string_list;
 	struct usb_configuration c;
@@ -75,6 +80,8 @@ struct config_usb_cfg {
 	struct usb_gadget_strings *gstrings[MAX_USB_STRING_LANGS + 1];
 };
 
+#define USB_MAX_STRING_WITH_NULL_LEN	(USB_MAX_STRING_LEN + 1)
+
 static inline struct config_usb_cfg *to_config_usb_cfg(struct config_item *item)
 {
 	return container_of(to_config_group(item), struct config_usb_cfg,
@@ -89,11 +96,16 @@ static inline struct gadget_info *cfg_to_gadget_info(struct config_usb_cfg *cfg)
 struct gadget_language {
 	struct usb_gadget_strings stringtab_dev;
 	struct usb_string strings[USB_GADGET_FIRST_AVAIL_IDX];
-	char *manufacturer;
-	char *product;
-	char *serialnumber;
+	/* Keep the backing storage stable while USB string tables reference it. */
+	char manufacturer[USB_MAX_STRING_WITH_NULL_LEN];
+	char product[USB_MAX_STRING_WITH_NULL_LEN];
+	char serialnumber[USB_MAX_STRING_WITH_NULL_LEN];
+	bool manufacturer_set;
+	bool product_set;
+	bool serialnumber_set;
 
 	struct config_group group;
+	struct gadget_info *gi;
 	struct list_head list;
 	struct list_head gadget_strings;
 	unsigned int nstrings;
@@ -102,19 +114,20 @@ struct gadget_language {
 struct gadget_config_name {
 	struct usb_gadget_strings stringtab_dev;
 	struct usb_string strings;
-	char *configuration;
+	/* Keep the backing storage stable while USB string tables reference it. */
+	char configuration[USB_MAX_STRING_WITH_NULL_LEN];
+	bool configuration_set;
 
 	struct config_group group;
+	struct gadget_info *gi;
 	struct list_head list;
 };
 
-#define USB_MAX_STRING_WITH_NULL_LEN	(USB_MAX_STRING_LEN+1)
-
-static int usb_string_copy(const char *s, char **s_copy)
+static int usb_string_copy(const char *s, char *s_copy, bool *s_set,
+			   struct gadget_info *gi)
 {
 	int ret;
-	char *str;
-	char *copy = *s_copy;
+	unsigned long flags;
 
 	ret = strlen(s);
 	if (ret > USB_MAX_STRING_LEN)
@@ -122,17 +135,12 @@ static int usb_string_copy(const char *s, char **s_copy)
 	if (ret < 1)
 		return -EINVAL;
 
-	if (copy) {
-		str = copy;
-	} else {
-		str = kzalloc(USB_MAX_STRING_WITH_NULL_LEN, GFP_KERNEL);
-		if (!str)
-			return -ENOMEM;
-	}
-	memcpy(str, s, ret + 1);
-	if (str[ret - 1] == '\n')
-		str[ret - 1] = '\0';
-	*s_copy = str;
+	spin_lock_irqsave(&gi->spinlock, flags);
+	memcpy(s_copy, s, ret + 1);
+	if (s_copy[ret - 1] == '\n')
+		s_copy[ret - 1] = '\0';
+	*s_set = true;
+	spin_unlock_irqrestore(&gi->spinlock, flags);
 	return 0;
 }
 
@@ -268,6 +276,20 @@ static int unregister_gadget(struct gadget_info *gi)
 	return 0;
 }
 
+static void configfs_unbind_gadget(struct gadget_info *gi)
+{
+	lockdep_assert_held(&gi->lock);
+
+	/* Return with bind_lock held so callers can update bind-visible state. */
+	mutex_lock(&gi->bind_lock);
+	if (gi->bound) {
+		/* The unbind callback takes bind_lock, so drop it around unregister. */
+		mutex_unlock(&gi->bind_lock);
+		unregister_gadget(gi);
+		mutex_lock(&gi->bind_lock);
+	}
+}
+
 static ssize_t gadget_dev_desc_UDC_store(struct config_item *item,
 		const char *page, size_t len)
 {
@@ -418,7 +440,6 @@ static void gadget_config_attr_release(struct config_item *item)
 	struct config_usb_cfg *cfg = to_config_usb_cfg(item);
 
 	WARN_ON(!list_empty(&cfg->c.functions));
-	list_del(&cfg->c.list);
 	kfree(cfg->c.label);
 	kfree(cfg);
 }
@@ -437,13 +458,14 @@ static int config_usb_cfg_link(
 	int ret;
 
 	mutex_lock(&gi->lock);
+	mutex_lock(&gi->bind_lock);
 	/*
 	 * Make sure this function is from within our _this_ gadget and not
 	 * from another gadget or a random directory.
 	 * Also a function instance can only be linked once.
 	 */
 
-	if (gi->composite.gadget_driver.udc_name) {
+	if (gi->bound) {
 		ret = -EINVAL;
 		goto out;
 	}
@@ -476,6 +498,7 @@ static int config_usb_cfg_link(
 	list_add_tail(&f->list, &cfg->func_list);
 	ret = 0;
 out:
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 	return ret;
 }
@@ -492,24 +515,22 @@ static void config_usb_cfg_unlink(
 	struct usb_function *f;
 
 	/*
-	 * ideally I would like to forbid to unlink functions while a gadget is
-	 * bound to an UDC. Since this isn't possible at the moment, we simply
-	 * force an unbind, the function is available here and then we can
-	 * remove the function.
+	 * If the gadget is bound, unbind it before removing the function. If a
+	 * UDC was removed dynamically, keep the driver registered so it can bind
+	 * again with the updated function list.
 	 */
 	mutex_lock(&gi->lock);
-	if (gi->composite.gadget_driver.udc_name)
-		unregister_gadget(gi);
-	WARN_ON(gi->composite.gadget_driver.udc_name);
-
+	configfs_unbind_gadget(gi);
 	list_for_each_entry(f, &cfg->func_list, list) {
 		if (f->fi == fi) {
 			list_del(&f->list);
+			mutex_unlock(&gi->bind_lock);
 			usb_put_function(f);
 			mutex_unlock(&gi->lock);
 			return;
 		}
 	}
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 	WARN(1, "Unable to locate function to unbind\n");
 }
@@ -643,7 +664,9 @@ static struct config_group *function_make(
 	gi = container_of(group, struct gadget_info, functions_group);
 
 	mutex_lock(&gi->lock);
+	mutex_lock(&gi->bind_lock);
 	list_add_tail(&fi->cfs_list, &gi->available_func);
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 	return &fi->group;
 }
@@ -658,7 +681,9 @@ static void function_drop(
 	gi = container_of(group, struct gadget_info, functions_group);
 
 	mutex_lock(&gi->lock);
+	mutex_lock(&gi->bind_lock);
 	list_del(&fi->cfs_list);
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 	config_item_put(item);
 }
@@ -684,9 +709,6 @@ static void gadget_config_name_attr_release(struct config_item *item)
 {
 	struct gadget_config_name *cn = to_gadget_config_name(item);
 
-	kfree(cn->configuration);
-
-	list_del(&cn->list);
 	kfree(cn);
 }
 
@@ -730,6 +752,7 @@ static struct config_group *config_desc_make(
 	cfg = kzalloc_obj(*cfg);
 	if (!cfg)
 		return ERR_PTR(-ENOMEM);
+	cfg->gi = gi;
 	cfg->c.label = kstrdup(buf, GFP_KERNEL);
 	if (!cfg->c.label) {
 		ret = -ENOMEM;
@@ -740,19 +763,35 @@ static struct config_group *config_desc_make(
 	cfg->c.bmAttributes = USB_CONFIG_ATT_ONE;
 	INIT_LIST_HEAD(&cfg->string_list);
 	INIT_LIST_HEAD(&cfg->func_list);
+	INIT_LIST_HEAD(&cfg->c.functions);
+
+	mutex_lock(&gi->lock);
+	mutex_lock(&gi->bind_lock);
+	if (gi->bound) {
+		ret = -EBUSY;
+		goto err_bind_unlock;
+	}
 
 	config_group_init_type_name(&cfg->group, name,
 				&gadget_config_type);
-
 	config_group_init_type_name(&cfg->strings_group, "strings",
 			&gadget_config_name_strings_type);
 	configfs_add_default_group(&cfg->strings_group, &cfg->group);
 
 	ret = usb_add_config_only(&gi->cdev, &cfg->c);
+	mutex_unlock(&gi->bind_lock);
+	mutex_unlock(&gi->lock);
 	if (ret)
-		goto err;
+		goto err_item;
 
 	return &cfg->group;
+err_item:
+	config_item_put(&cfg->group.cg_item);
+	return ERR_PTR(ret);
+err_bind_unlock:
+	mutex_unlock(&gi->bind_lock);
+	mutex_unlock(&gi->lock);
+	goto err;
 err:
 	kfree(cfg->c.label);
 	kfree(cfg);
@@ -763,6 +802,16 @@ static void config_desc_drop(
 		struct config_group *group,
 		struct config_item *item)
 {
+	struct gadget_info *gi = container_of(group, struct gadget_info,
+						      configs_group);
+	struct config_usb_cfg *cfg = to_config_usb_cfg(item);
+
+	mutex_lock(&gi->lock);
+	configfs_unbind_gadget(gi);
+	list_del(&cfg->c.list);
+	mutex_unlock(&gi->bind_lock);
+	mutex_unlock(&gi->lock);
+
 	config_item_put(item);
 }
 
@@ -791,11 +840,6 @@ static void gadget_language_attr_release(struct config_item *item)
 {
 	struct gadget_language *gs = to_gadget_language(item);
 
-	kfree(gs->manufacturer);
-	kfree(gs->product);
-	kfree(gs->serialnumber);
-
-	list_del(&gs->list);
 	kfree(gs);
 }
 
@@ -805,36 +849,50 @@ static const struct configfs_item_operations gadget_language_langid_item_ops = {
 
 static ssize_t gadget_string_id_show(struct config_item *item, char *page)
 {
+	struct gadget_language *language = to_gadget_language(item->ci_parent);
 	struct gadget_string *string = to_gadget_string(item);
 	int ret;
 
+	mutex_lock(&language->gi->lock);
 	ret = sprintf(page, "%u\n", string->usb_string.id);
+	mutex_unlock(&language->gi->lock);
 	return ret;
 }
 CONFIGFS_ATTR_RO(gadget_string_, id);
 
 static ssize_t gadget_string_s_show(struct config_item *item, char *page)
 {
+	struct gadget_language *language = to_gadget_language(item->ci_parent);
 	struct gadget_string *string = to_gadget_string(item);
 	int ret;
 
+	mutex_lock(&language->gi->lock);
 	ret = sysfs_emit(page, "%s\n", string->string);
+	mutex_unlock(&language->gi->lock);
 	return ret;
 }
 
 static ssize_t gadget_string_s_store(struct config_item *item, const char *page,
 				     size_t len)
 {
+	struct gadget_language *language = to_gadget_language(item->ci_parent);
 	struct gadget_string *string = to_gadget_string(item);
+	unsigned long flags;
 	int size = min(sizeof(string->string), len + 1);
 	ssize_t cpy_len;
 
 	if (len > USB_MAX_STRING_LEN)
 		return -EINVAL;
 
+	mutex_lock(&language->gi->lock);
+	mutex_lock(&language->gi->bind_lock);
+	spin_lock_irqsave(&language->gi->spinlock, flags);
 	cpy_len = strscpy(string->string, page, size);
 	if (cpy_len > 0 && string->string[cpy_len - 1] == '\n')
 		string->string[cpy_len - 1] = 0;
+	spin_unlock_irqrestore(&language->gi->spinlock, flags);
+	mutex_unlock(&language->gi->bind_lock);
+	mutex_unlock(&language->gi->lock);
 	return len;
 }
 CONFIGFS_ATTR(gadget_string_, s);
@@ -874,11 +932,15 @@ static struct config_item *gadget_language_string_make(struct config_group *grou
 	if (!string)
 		return ERR_PTR(-ENOMEM);
 
-	string->usb_string.id = language->nstrings++;
 	string->usb_string.s = string->string;
-	list_add_tail(&string->list, &language->gadget_strings);
 
+	mutex_lock(&language->gi->lock);
+	mutex_lock(&language->gi->bind_lock);
 	config_item_init_type_name(&string->item, name, &gadget_string_type);
+	string->usb_string.id = language->nstrings++;
+	list_add_tail(&string->list, &language->gadget_strings);
+	mutex_unlock(&language->gi->bind_lock);
+	mutex_unlock(&language->gi->lock);
 
 	return &string->item;
 }
@@ -893,12 +955,18 @@ static void gadget_language_string_drop(struct config_group *group,
 	language = to_gadget_language(&group->cg_item);
 	string = to_gadget_string(item);
 
+	mutex_lock(&language->gi->lock);
+	configfs_unbind_gadget(language->gi);
 	list_del(&string->list);
 	language->nstrings--;
 
 	/* Reset the ids for the language's strings to guarantee a continuous set */
 	list_for_each_entry(string, &language->gadget_strings, list)
 		string->usb_string.id = i++;
+	mutex_unlock(&language->gi->bind_lock);
+	mutex_unlock(&language->gi->lock);
+
+	config_item_put(item);
 }
 
 static const struct configfs_group_operations gadget_language_langid_group_ops = {
@@ -929,26 +997,33 @@ static struct config_group *gadget_language_make(struct config_group *group,
 	ret = check_user_usb_string(name, &new->stringtab_dev);
 	if (ret)
 		goto err;
-	config_group_init_type_name(&new->group, name,
-				    &gadget_language_type);
 
 	gi = container_of(group, struct gadget_info, strings_group);
+	mutex_lock(&gi->lock);
+	mutex_lock(&gi->bind_lock);
 	ret = -EEXIST;
 	list_for_each_entry(gs, &gi->string_list, list) {
 		if (gs->stringtab_dev.language == new->stringtab_dev.language)
-			goto err;
+			goto err_unlock;
 		langs++;
 	}
 	ret = -EOVERFLOW;
 	if (langs >= MAX_USB_STRING_LANGS)
-		goto err;
+		goto err_unlock;
 
-	list_add_tail(&new->list, &gi->string_list);
+	config_group_init_type_name(&new->group, name,
+				    &gadget_language_type);
+	new->gi = gi;
 	INIT_LIST_HEAD(&new->gadget_strings);
-
-	/* We have the default manufacturer, product and serialnumber strings */
 	new->nstrings = 3;
+	list_add_tail(&new->list, &gi->string_list);
+	mutex_unlock(&gi->bind_lock);
+	mutex_unlock(&gi->lock);
+
 	return &new->group;
+err_unlock:
+	mutex_unlock(&gi->bind_lock);
+	mutex_unlock(&gi->lock);
 err:
 	kfree(new);
 	return ERR_PTR(ret);
@@ -957,6 +1032,16 @@ static struct config_group *gadget_language_make(struct config_group *group,
 static void gadget_language_drop(struct config_group *group,
 				 struct config_item *item)
 {
+	struct gadget_info *gi = container_of(group, struct gadget_info,
+					      strings_group);
+	struct gadget_language *language = to_gadget_language(item);
+
+	mutex_lock(&gi->lock);
+	configfs_unbind_gadget(gi);
+	list_del(&language->list);
+	mutex_unlock(&gi->bind_lock);
+	mutex_unlock(&gi->lock);
+
 	config_item_put(item);
 }
 
@@ -1226,6 +1311,7 @@ static int os_desc_link(struct config_item *os_desc_ci,
 	int ret;
 
 	mutex_lock(&gi->lock);
+	mutex_lock(&gi->bind_lock);
 	list_for_each_entry(iter, &cdev->configs, list) {
 		if (iter != &c_target->c)
 			continue;
@@ -1246,6 +1332,7 @@ static int os_desc_link(struct config_item *os_desc_ci,
 	ret = 0;
 
 out:
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 	return ret;
 }
@@ -1257,10 +1344,9 @@ static void os_desc_unlink(struct config_item *os_desc_ci,
 	struct usb_composite_dev *cdev = &gi->cdev;
 
 	mutex_lock(&gi->lock);
-	if (gi->composite.gadget_driver.udc_name)
-		unregister_gadget(gi);
+	configfs_unbind_gadget(gi);
 	cdev->os_desc_config = NULL;
-	WARN_ON(gi->composite.gadget_driver.udc_name);
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 }
 
@@ -1586,6 +1672,8 @@ static void purge_configs_funcs(struct gadget_info *gi)
 {
 	struct usb_configuration	*c;
 
+	lockdep_assert_held(&gi->bind_lock);
+
 	list_for_each_entry(c, &gi->cdev.configs, list) {
 		struct usb_function *f, *tmp;
 		struct config_usb_cfg *cfg;
@@ -1624,6 +1712,8 @@ configfs_attach_gadget_strings(struct gadget_info *gi)
 	int nstrings = -1;
 	unsigned int j;
 
+	lockdep_assert_held(&gi->bind_lock);
+
 	list_for_each(iter, &gi->string_list)
 		nlangs++;
 
@@ -1654,11 +1744,14 @@ configfs_attach_gadget_strings(struct gadget_info *gi)
 		}
 
 		stringtab[USB_GADGET_MANUFACTURER_IDX].id = USB_GADGET_MANUFACTURER_IDX;
-		stringtab[USB_GADGET_MANUFACTURER_IDX].s = language->manufacturer;
+		stringtab[USB_GADGET_MANUFACTURER_IDX].s =
+			language->manufacturer_set ? language->manufacturer : NULL;
 		stringtab[USB_GADGET_PRODUCT_IDX].id = USB_GADGET_PRODUCT_IDX;
-		stringtab[USB_GADGET_PRODUCT_IDX].s = language->product;
+		stringtab[USB_GADGET_PRODUCT_IDX].s =
+			language->product_set ? language->product : NULL;
 		stringtab[USB_GADGET_SERIAL_IDX].id = USB_GADGET_SERIAL_IDX;
-		stringtab[USB_GADGET_SERIAL_IDX].s = language->serialnumber;
+		stringtab[USB_GADGET_SERIAL_IDX].s =
+			language->serialnumber_set ? language->serialnumber : NULL;
 
 		j = USB_GADGET_FIRST_AVAIL_IDX;
 		list_for_each_entry(string, &language->gadget_strings, list) {
@@ -1684,6 +1777,25 @@ configfs_attach_gadget_strings(struct gadget_info *gi)
 	return us;
 }
 
+static void configfs_reset_device_string_ids(struct gadget_info *gi)
+{
+	gi->cdev.usb_strings = NULL;
+	gi->cdev.desc.iManufacturer = 0;
+	gi->cdev.desc.iProduct = 0;
+	gi->cdev.desc.iSerialNumber = 0;
+}
+
+static void configfs_reset_string_ids(struct gadget_info *gi)
+{
+	struct usb_configuration *config;
+
+	lockdep_assert_held(&gi->bind_lock);
+
+	configfs_reset_device_string_ids(gi);
+	list_for_each_entry(config, &gi->cdev.configs, list)
+		config->iConfiguration = 0;
+}
+
 static int configfs_composite_bind(struct usb_gadget *gadget,
 		struct usb_gadget_driver *gdriver)
 {
@@ -1695,14 +1807,25 @@ static int configfs_composite_bind(struct usb_gadget *gadget,
 	struct usb_string		*s;
 	unsigned			i;
 	int				ret;
+	unsigned long			flags;
 
-	/* the gi->lock is hold by the caller */
+	mutex_lock(&gi->bind_lock);
+	lockdep_assert_held(&gi->bind_lock);
+	configfs_reset_string_ids(gi);
+	spin_lock_irqsave(&gi->spinlock, flags);
 	gi->unbind = 0;
+	spin_unlock_irqrestore(&gi->spinlock, flags);
+	gi->bound = false;
 	cdev->gadget = gadget;
 	set_gadget_data(gadget, cdev);
 	ret = composite_dev_prepare(composite, cdev);
-	if (ret)
+	if (ret) {
+		spin_lock_irqsave(&gi->spinlock, flags);
+		gi->unbind = 1;
+		spin_unlock_irqrestore(&gi->spinlock, flags);
+		mutex_unlock(&gi->bind_lock);
 		return ret;
+	}
 	/* and now the gadget bind */
 	ret = -EINVAL;
 
@@ -1787,7 +1910,7 @@ static int configfs_composite_bind(struct usb_gadget *gadget,
 			list_for_each_entry(cn, &cfg->string_list, list) {
 				cfg->gstrings[i] = &cn->stringtab_dev;
 				cn->stringtab_dev.strings = &cn->strings;
-				cn->strings.s = cn->configuration;
+				cn->strings.s = cn->configuration_set ? cn->configuration : NULL;
 				i++;
 			}
 			cfg->gstrings[i] = NULL;
@@ -1820,12 +1943,19 @@ static int configfs_composite_bind(struct usb_gadget *gadget,
 	}
 
 	usb_ep_autoconfig_reset(cdev->gadget);
+	gi->bound = true;
+	mutex_unlock(&gi->bind_lock);
 	return 0;
 
 err_purge_funcs:
 	purge_configs_funcs(gi);
 err_comp_cleanup:
 	composite_dev_cleanup(cdev);
+	configfs_reset_string_ids(gi);
+	spin_lock_irqsave(&gi->spinlock, flags);
+	gi->unbind = 1;
+	spin_unlock_irqrestore(&gi->spinlock, flags);
+	mutex_unlock(&gi->bind_lock);
 	return ret;
 }
 
@@ -1833,12 +1963,13 @@ static void configfs_composite_unbind(struct usb_gadget *gadget)
 {
 	struct usb_composite_dev	*cdev;
 	struct gadget_info		*gi;
+	struct usb_configuration	*config;
 	unsigned long flags;
 
-	/* the gi->lock is hold by the caller */
-
 	cdev = get_gadget_data(gadget);
 	gi = container_of(cdev, struct gadget_info, cdev);
+	mutex_lock(&gi->bind_lock);
+	lockdep_assert_held(&gi->bind_lock);
 	spin_lock_irqsave(&gi->spinlock, flags);
 	gi->unbind = 1;
 	spin_unlock_irqrestore(&gi->spinlock, flags);
@@ -1847,13 +1978,18 @@ static void configfs_composite_unbind(struct usb_gadget *gadget)
 	otg_desc[0] = NULL;
 	purge_configs_funcs(gi);
 	composite_dev_cleanup(cdev);
+	configfs_reset_device_string_ids(gi);
 	usb_ep_autoconfig_reset(cdev->gadget);
 	spin_lock_irqsave(&gi->spinlock, flags);
 	cdev->gadget = NULL;
 	cdev->deactivations = 0;
 	gadget->deactivated = false;
+	list_for_each_entry(config, &gi->cdev.configs, list)
+		config->iConfiguration = 0;
+	gi->bound = false;
 	set_gadget_data(gadget, NULL);
 	spin_unlock_irqrestore(&gi->spinlock, flags);
+	mutex_unlock(&gi->bind_lock);
 }
 
 static int configfs_composite_setup(struct usb_gadget *gadget,
@@ -2027,6 +2163,7 @@ static struct config_group *gadgets_make(
 
 	spin_lock_init(&gi->spinlock);
 	mutex_init(&gi->lock);
+	mutex_init(&gi->bind_lock);
 	INIT_LIST_HEAD(&gi->string_list);
 	INIT_LIST_HEAD(&gi->available_func);
 
@@ -2059,6 +2196,14 @@ static struct config_group *gadgets_make(
 
 static void gadgets_drop(struct config_group *group, struct config_item *item)
 {
+	struct gadget_info *gi = to_gadget_info(item);
+
+	/* The UDC may be gone while the gadget driver remains registered. */
+	mutex_lock(&gi->lock);
+	if (gi->composite.gadget_driver.udc_name)
+		unregister_gadget(gi);
+	mutex_unlock(&gi->lock);
+
 	config_item_put(item);
 }
 
diff --git a/include/linux/usb/gadget_configfs.h b/include/linux/usb/gadget_configfs.h
index c1eb4cbc36..2ac2920137 100644
--- a/include/linux/usb/gadget_configfs.h
+++ b/include/linux/usb/gadget_configfs.h
@@ -9,9 +9,14 @@ static ssize_t __struct##_##__name##_store(struct config_item *item, \
 		const char *page, size_t len)		\
 {							\
 	struct __struct *gs = to_##__struct(item);	\
+	struct gadget_info *gi = gs->gi;		\
 	int ret;					\
 							\
-	ret = usb_string_copy(page, &gs->__name);	\
+	mutex_lock(&gi->lock);				\
+	mutex_lock(&gi->bind_lock);			\
+	ret = usb_string_copy(page, gs->__name, &gs->__name##_set, gi);	\
+	mutex_unlock(&gi->bind_lock);			\
+	mutex_unlock(&gi->lock);				\
 	if (ret)					\
 		return ret;				\
 	return len;					\
@@ -21,7 +26,13 @@ static ssize_t __struct##_##__name##_store(struct config_item *item, \
 static ssize_t __struct##_##__name##_show(struct config_item *item, char *page) \
 {	\
 	struct __struct *gs = to_##__struct(item);	\
-	return sprintf(page, "%s\n", gs->__name ?: "");	\
+	struct gadget_info *gi = gs->gi;		\
+	ssize_t ret;					\
+\
+	mutex_lock(&gi->lock);				\
+	ret = sprintf(page, "%s\n", gs->__name);	\
+	mutex_unlock(&gi->lock);			\
+	return ret;					\
 }
 
 #define GS_STRINGS_RW(struct_name, _name)	\
@@ -45,7 +56,8 @@ static const struct config_item_type struct_in##_langid_type = {	\
 			struct config_group *group,			\
 			const char *name)				\
 	{								\
-	struct struct_member *gi;					\
+	struct struct_member *parent;					\
+	struct gadget_info *gi;						\
 	struct struct_in *gs;						\
 	struct struct_in *new;						\
 	int langs = 0;							\
@@ -58,22 +70,30 @@ static const struct config_item_type struct_in##_langid_type = {	\
 	ret = check_user_usb_string(name, &new->stringtab_dev);		\
 	if (ret)							\
 		goto err;						\
-	config_group_init_type_name(&new->group, name,			\
-			&struct_in##_langid_type);			\
-									\
-	gi = container_of(group, struct struct_member, strings_group);	\
+	parent = container_of(group, struct struct_member, strings_group); \
+	gi = parent->gi;						\
+	mutex_lock(&gi->lock);						\
+	mutex_lock(&gi->bind_lock);					\
 	ret = -EEXIST;							\
-	list_for_each_entry(gs, &gi->string_list, list) {		\
+	list_for_each_entry(gs, &parent->string_list, list) {		\
 		if (gs->stringtab_dev.language == new->stringtab_dev.language) \
-			goto err;					\
+			goto err_unlock;				\
 		langs++;						\
 	}								\
 	ret = -EOVERFLOW;						\
 	if (langs >= MAX_USB_STRING_LANGS)				\
-		goto err;						\
+		goto err_unlock;					\
+	config_group_init_type_name(&new->group, name,			\
+			&struct_in##_langid_type);			\
 									\
-	list_add_tail(&new->list, &gi->string_list);			\
+	new->gi = gi;							\
+	list_add_tail(&new->list, &parent->string_list);		\
+	mutex_unlock(&gi->bind_lock);					\
+	mutex_unlock(&gi->lock);					\
 	return &new->group;						\
+err_unlock:								\
+	mutex_unlock(&gi->bind_lock);					\
+	mutex_unlock(&gi->lock);					\
 err:									\
 	kfree(new);							\
 	return ERR_PTR(ret);						\
@@ -83,6 +103,18 @@ static void struct_in##_strings_drop(					\
 		struct config_group *group,				\
 		struct config_item *item)				\
 {									\
+	struct struct_member *parent;					\
+	struct gadget_info *gi;						\
+	struct struct_in *gs;						\
+									\
+	parent = container_of(group, struct struct_member, strings_group); \
+	gi = parent->gi;						\
+	gs = container_of(to_config_group(item), struct struct_in, group); \
+	mutex_lock(&gi->lock);						\
+	configfs_unbind_gadget(gi);					\
+	list_del(&gs->list);						\
+	mutex_unlock(&gi->bind_lock);					\
+	mutex_unlock(&gi->lock);					\
 	config_item_put(item);						\
 }									\
 									\
-- 
2.34.1

