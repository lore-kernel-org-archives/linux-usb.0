Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222829;
	b=uqHVr/cjPRL5tEY4h3B4F7L7GRZ23uWMgfsahakdaSxKPJ8eHhd+TdREn2nZPDFxpD3S
	 z9a7nUah5TcwJsCi4XPQPXmzuqci3uhNBaomMD5AqtMrFi3IWsY5IXzDA9mdjx0gv3b/M
	 8jufTgG5UZcDQADPQRqIsetlNXnNpuoaT640qBksRMMe/nrmyIBM4x5XT2wW3bf4ZfJz9
	 yKpw7jfFUPAsu8seISZEe57JqGsZDJK4srPsghcqGT3y7jTL/cg1kWPBHG1Dpl72MFQsz
	 ImtLvLukGGDRj5stACaIrVTruLMvi2+FSUPe8nbaWFITW4SziWSe7dBGif/yaOpb/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222829;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=X2j9z6rgZyKYfO1o46Cx2jQusuth2QSG0ODX3H/MOa0=;
	b=Zx/RnL6S0g6kL+M75ZILssyW5uC8MTaoo7euOXUgqBaDuJfbAWNcro+FoEqEa5CXWKLl
	 SO8z9+fpYQq+iDDd3l0MmEqxgt9VHcbGqahPNPY+s88hn4e+QsP1abzv/yizzSSmCa84j
	 qkVFWgIhTQbiDurGi4pr4NGezfXrGibm1jaE5XbVdDYbe94V8M57W9/fCsXbgbsNu6ra+
	 YBe7OM10q/FJjPidAFuCfjNwIIdLFXf1WwEaQoIdwEaGN23nTj2r71BGsrvvI/eRQXsav
	 agr/jwDjlHZbEhYLSWwSTHhOFUaf7KcI7APKxIx46T8J5sOtshtM0jP6qQPAm99rWsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7E02D606A32D;
	Mon, 14 Dec 2026 04:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E02D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=X2j9z6rgZyKYfO1o46Cx2jQusuth2QSG0ODX3H/MOa0=; b=iI5vpo/UTrpbk
	ouqiJIMpXVvbYDVes1cYJGkd2xwPL/5mWTPDjdqulXtKo61ErGIaN9Jp5onrPnJW
	h9J6qsHgVFyE9kefRbVEB/r6V33tkfLcR6tx7Mp4JHiBRxGxBavSGb+8Gl9h/nQQ
	c0z0YeC+G7fsGDkPFI2tIVckDbqD9E=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [2408:8670:ae1:0:72e3:60e1:86fc:b33])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkD2HZSYcR9rrLY8AA--.46305S2;
	Mon, 14 Dec 2026 12:33:29 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH] usb: gadget: configfs: unbind before dropping strings
Date: Mon, 14 Dec 2026 12:33:25 +0800
Message-Id: <20261214043325.3007547-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BbQMCkD2HZSYcR9rrLY8AA--.46305S2
X-Coremail-Antispam: 1UD129KBjvAXoWfGr1DZry7Kw17JrWfKFy7trb_yoW8Jw1xKo
	WxX3Z8XF48GF10q3y8trZ5JFZ5ua1v9Fy5tr1ruwn29Fn3Ca43Aa4jvr43Zay7Wr13Gr4k
	Aw1Sgay7Wa1rJF45n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYd7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20xva
	j40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVWU
	JVW8JwA2z4x0Y4vEx4A2jsIE14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCY02Avz4vEIxC_Gryl42xK82IYc2Ij64vIr4
	1l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK
	67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI
	8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAv
	wI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14
	v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0pRxcTLUUUUU=
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUEEWsau3+AJgAEsG

usb_gstrings_attach() copies the string tables but keeps pointers to the
string data owned by configfs. If userspace removes a language or
configuration string group while the gadget is bound, the group release
frees data that a later USB string-descriptor request can still read.

Serialize string and configuration list updates with gi->lock. Before
dropping a string group or configuration, unbind the gadget; this stops
new setup callbacks, and gi->spinlock makes unbind wait for any setup
callback already reading a string. Remove list entries in the drop
callbacks before releasing the configfs item.

Reject adding configurations or strings, and changing string contents,
while the gadget is bound. Reset cdev's cached string pointer and the
assigned descriptor string IDs after bind cleanup so a later bind cannot
reuse stale state.

Reported-by: syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=87802e8946bb3ca6c325
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 drivers/usb/gadget/configfs.c       |  123 ++++++++++++++++++++++++++++++-----
 include/linux/usb/gadget_configfs.h |   54 +++++++++++++--
 2 files changed, 151 insertions(+), 26 deletions(-)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -68,6 +68,7 @@
 
 struct config_usb_cfg {
 	struct config_group group;
+	struct gadget_info *gi;
 	struct config_group strings_group;
 	struct list_head string_list;
 	struct usb_configuration c;
@@ -94,6 +95,7 @@
 	char *serialnumber;
 
 	struct config_group group;
+	struct gadget_info *gi;
 	struct list_head list;
 	struct list_head gadget_strings;
 	unsigned int nstrings;
@@ -105,6 +107,7 @@
 	char *configuration;
 
 	struct config_group group;
+	struct gadget_info *gi;
 	struct list_head list;
 };
 
@@ -268,6 +271,15 @@
 	return 0;
 }
 
+static void configfs_unbind_gadget(struct gadget_info *gi)
+{
+	lockdep_assert_held(&gi->lock);
+
+	if (gi->composite.gadget_driver.udc_name)
+		unregister_gadget(gi);
+	WARN_ON(gi->composite.gadget_driver.udc_name);
+}
+
 static ssize_t gadget_dev_desc_UDC_store(struct config_item *item,
 		const char *page, size_t len)
 {
@@ -418,7 +430,6 @@
 	struct config_usb_cfg *cfg = to_config_usb_cfg(item);
 
 	WARN_ON(!list_empty(&cfg->c.functions));
-	list_del(&cfg->c.list);
 	kfree(cfg->c.label);
 	kfree(cfg);
 }
@@ -685,8 +696,6 @@
 	struct gadget_config_name *cn = to_gadget_config_name(item);
 
 	kfree(cn->configuration);
-
-	list_del(&cn->list);
 	kfree(cn);
 }
 
@@ -730,6 +739,7 @@
 	cfg = kzalloc_obj(*cfg);
 	if (!cfg)
 		return ERR_PTR(-ENOMEM);
+	cfg->gi = gi;
 	cfg->c.label = kstrdup(buf, GFP_KERNEL);
 	if (!cfg->c.label) {
 		ret = -ENOMEM;
@@ -740,19 +750,31 @@
 	cfg->c.bmAttributes = USB_CONFIG_ATT_ONE;
 	INIT_LIST_HEAD(&cfg->string_list);
 	INIT_LIST_HEAD(&cfg->func_list);
+	INIT_LIST_HEAD(&cfg->c.functions);
+
+	mutex_lock(&gi->lock);
+	if (gi->composite.gadget_driver.udc_name) {
+		ret = -EBUSY;
+		goto err_unlock;
+	}
 
 	config_group_init_type_name(&cfg->group, name,
 				&gadget_config_type);
-
 	config_group_init_type_name(&cfg->strings_group, "strings",
 			&gadget_config_name_strings_type);
 	configfs_add_default_group(&cfg->strings_group, &cfg->group);
 
 	ret = usb_add_config_only(&gi->cdev, &cfg->c);
+	mutex_unlock(&gi->lock);
 	if (ret)
-		goto err;
+		goto err_item;
 
 	return &cfg->group;
+err_item:
+	config_item_put(&cfg->group.cg_item);
+	return ERR_PTR(ret);
+err_unlock:
+	mutex_unlock(&gi->lock);
 err:
 	kfree(cfg->c.label);
 	kfree(cfg);
@@ -763,6 +785,15 @@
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
+	mutex_unlock(&gi->lock);
+
 	config_item_put(item);
 }
 
@@ -794,8 +825,6 @@
 	kfree(gs->manufacturer);
 	kfree(gs->product);
 	kfree(gs->serialnumber);
-
-	list_del(&gs->list);
 	kfree(gs);
 }
 
@@ -805,26 +834,34 @@
 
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
+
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
 	int size = min(sizeof(string->string), len + 1);
 	ssize_t cpy_len;
@@ -832,11 +869,19 @@
 	if (len > USB_MAX_STRING_LEN)
 		return -EINVAL;
 
+	mutex_lock(&language->gi->lock);
+	if (language->gi->composite.gadget_driver.udc_name) {
+		mutex_unlock(&language->gi->lock);
+		return -EBUSY;
+	}
+
 	cpy_len = strscpy(string->string, page, size);
 	if (cpy_len > 0 && string->string[cpy_len - 1] == '\n')
 		string->string[cpy_len - 1] = 0;
+	mutex_unlock(&language->gi->lock);
 	return len;
 }
+
 CONFIGFS_ATTR(gadget_string_, s);
 
 static struct configfs_attribute *gadget_string_attrs[] = {
@@ -874,11 +919,18 @@
 	if (!string)
 		return ERR_PTR(-ENOMEM);
 
-	string->usb_string.id = language->nstrings++;
 	string->usb_string.s = string->string;
-	list_add_tail(&string->list, &language->gadget_strings);
 
+	mutex_lock(&language->gi->lock);
+	if (language->gi->composite.gadget_driver.udc_name) {
+		mutex_unlock(&language->gi->lock);
+		kfree(string);
+		return ERR_PTR(-EBUSY);
+	}
 	config_item_init_type_name(&string->item, name, &gadget_string_type);
+	string->usb_string.id = language->nstrings++;
+	list_add_tail(&string->list, &language->gadget_strings);
+	mutex_unlock(&language->gi->lock);
 
 	return &string->item;
 }
@@ -893,12 +945,17 @@
 	language = to_gadget_language(&group->cg_item);
 	string = to_gadget_string(item);
 
+	mutex_lock(&language->gi->lock);
+	configfs_unbind_gadget(language->gi);
 	list_del(&string->list);
 	language->nstrings--;
 
 	/* Reset the ids for the language's strings to guarantee a continuous set */
 	list_for_each_entry(string, &language->gadget_strings, list)
 		string->usb_string.id = i++;
+	mutex_unlock(&language->gi->lock);
+
+	config_item_put(item);
 }
 
 static const struct configfs_group_operations gadget_language_langid_group_ops = {
@@ -929,26 +986,35 @@
 	ret = check_user_usb_string(name, &new->stringtab_dev);
 	if (ret)
 		goto err;
-	config_group_init_type_name(&new->group, name,
-				    &gadget_language_type);
 
 	gi = container_of(group, struct gadget_info, strings_group);
+	mutex_lock(&gi->lock);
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
-	INIT_LIST_HEAD(&new->gadget_strings);
+	if (gi->composite.gadget_driver.udc_name) {
+		ret = -EBUSY;
+		goto err_unlock;
+	}
 
-	/* We have the default manufacturer, product and serialnumber strings */
+	config_group_init_type_name(&new->group, name,
+				    &gadget_language_type);
+	new->gi = gi;
+	INIT_LIST_HEAD(&new->gadget_strings);
 	new->nstrings = 3;
+	list_add_tail(&new->list, &gi->string_list);
+	mutex_unlock(&gi->lock);
+
 	return &new->group;
+err_unlock:
+	mutex_unlock(&gi->lock);
 err:
 	kfree(new);
 	return ERR_PTR(ret);
@@ -957,6 +1023,15 @@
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
+	mutex_unlock(&gi->lock);
+
 	config_item_put(item);
 }
 
@@ -1682,6 +1757,19 @@
 	return us;
 }
 
+static void configfs_reset_string_ids(struct gadget_info *gi)
+{
+	struct usb_configuration *config;
+
+	gi->cdev.usb_strings = NULL;
+	gi->cdev.desc.iManufacturer = 0;
+	gi->cdev.desc.iProduct = 0;
+	gi->cdev.desc.iSerialNumber = 0;
+
+	list_for_each_entry(config, &gi->cdev.configs, list)
+		config->iConfiguration = 0;
+}
+
 static int configfs_composite_bind(struct usb_gadget *gadget,
 		struct usb_gadget_driver *gdriver)
 {
@@ -1695,6 +1783,7 @@
 	int				ret;
 
 	/* the gi->lock is hold by the caller */
+	configfs_reset_string_ids(gi);
 	gi->unbind = 0;
 	cdev->gadget = gadget;
 	set_gadget_data(gadget, cdev);
@@ -1824,6 +1913,7 @@
 	purge_configs_funcs(gi);
 err_comp_cleanup:
 	composite_dev_cleanup(cdev);
+	configfs_reset_string_ids(gi);
 	return ret;
 }
 
@@ -1845,6 +1935,7 @@
 	otg_desc[0] = NULL;
 	purge_configs_funcs(gi);
 	composite_dev_cleanup(cdev);
+	configfs_reset_string_ids(gi);
 	usb_ep_autoconfig_reset(cdev->gadget);
 	spin_lock_irqsave(&gi->spinlock, flags);
 	cdev->gadget = NULL;
diff --git a/include/linux/usb/gadget_configfs.h b/include/linux/usb/gadget_configfs.h
--- a/include/linux/usb/gadget_configfs.h
+++ b/include/linux/usb/gadget_configfs.h
@@ -9,9 +9,16 @@
 		const char *page, size_t len)		\
 {							\
 	struct __struct *gs = to_##__struct(item);	\
+	struct gadget_info *gi = gs->gi;		\
 	int ret;					\
 							\
+	mutex_lock(&gi->lock);				\
+	if (gi->composite.gadget_driver.udc_name) {	\
+		mutex_unlock(&gi->lock);			\
+		return -EBUSY;				\
+	}						\
 	ret = usb_string_copy(page, &gs->__name);	\
+	mutex_unlock(&gi->lock);				\
 	if (ret)					\
 		return ret;				\
 	return len;					\
@@ -21,7 +28,13 @@
 static ssize_t __struct##_##__name##_show(struct config_item *item, char *page) \
 {	\
 	struct __struct *gs = to_##__struct(item);	\
-	return sprintf(page, "%s\n", gs->__name ?: "");	\
+	struct gadget_info *gi = gs->gi;		\
+	ssize_t ret;					\
+\
+	mutex_lock(&gi->lock);				\
+	ret = sprintf(page, "%s\n", gs->__name ?: "");	\
+	mutex_unlock(&gi->lock);			\
+	return ret;					\
 }
 
 #define GS_STRINGS_RW(struct_name, _name)	\
@@ -45,7 +58,8 @@
 			struct config_group *group,			\
 			const char *name)				\
 	{								\
-	struct struct_member *gi;					\
+	struct struct_member *parent;					\
+	struct gadget_info *gi;						\
 	struct struct_in *gs;						\
 	struct struct_in *new;						\
 	int langs = 0;							\
@@ -58,22 +72,31 @@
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
+	if (gi->composite.gadget_driver.udc_name) {		\
+		ret = -EBUSY;					\
+		goto err_unlock;				\
+	}							\
+	config_group_init_type_name(&new->group, name,			\
+			&struct_in##_langid_type);			\
 									\
-	list_add_tail(&new->list, &gi->string_list);			\
+	new->gi = gi;							\
+	list_add_tail(&new->list, &parent->string_list);		\
+	mutex_unlock(&gi->lock);					\
 	return &new->group;						\
+err_unlock:								\
+	mutex_unlock(&gi->lock);					\
 err:									\
 	kfree(new);							\
 	return ERR_PTR(ret);						\
@@ -83,6 +106,17 @@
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
+	mutex_unlock(&gi->lock);					\
 	config_item_put(item);						\
 }									\
 									\

