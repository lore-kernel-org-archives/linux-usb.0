Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244353;
	b=Izu2uGPr0PE4R6ll/p0PSGzLDupNGwbd6hpCypv5U9eQOHftAuubaeWMXjEdbUTzMJXF
	 GBc9v/xDWw6uV80YEAoETPSC0uoognhb6ObhYdimu4Fw2g6vNn6YQENBDFRY2/9y4Fmen
	 E7XczW7OaFsr2dSOjiVJdRuMf8YYc4/EdVxoJ71IUPVtwYHbgsivifaO4EcyyYLK6H4ht
	 gkXzAYhgq5IQ9FC/fi+8rMnjC6b0iE5NATafSrb+nMPzdojQ9xGniTnVKW9A1/lqtEmKn
	 Y0bMhPcNjpVo1FrZ1HlkZCsIJumx/dRcYfYk8CXrI3b4GLk27W3h2ED/ZxsirYhEVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244353;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZcH53PB0WSuyKbRZ2Sv9XKjRaArY2FTTa7H8n909Izc=;
	b=R+e00tyMIzphEIIBWfk4kQ8C+mtZ/ii5VvTR2P6RZwTJ9lDd8rMm01cdSwzUPyTz3Ey+
	 bI/GOOFCZbYHQhUHWdzrqI5Xf7VA1dP/MH6HArZinlwWrXIVThdQIu4XwCiWKQgS5aWDB
	 7drepoH3UFIbIsM7CbFjXIYOV6IVoD2MSaW8YcGkMny2Hb3jJZk9Miq7U3B6GREPdgMQR
	 GMN0BPxSPH0xnH7XB4zhIST6hJKNQkUM6CCFvxX64FwAGzxn4aYx0Ikxzp2sccvoy49i3
	 xpjhbqRlp0+aDo6XJPTET00Tm9nJfz5ZFwMX7I3JYua0y9LADwOTN4fV6iCiKjk9j5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C9EAD606A31D;
	Mon, 14 Dec 2026 10:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EAD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZcH53PB0WSuyKbRZ2Sv9XKjRaArY2FTTa7H8n909Izc=; b=sTnzoUiTxvRP2
	o1H6hRa3VfPYWQ0A1nNuXo0AttLpS+ina0rwVU4ajseT1IiXytPt/dT5UrYHObPd
	TJbmEsIcq4LUw3q6hfMR7mxk7dUiJ78wRgOyEbVbbi+lFEHUEky7ZJDG4tvw+eBC
	j+CgJ41xxcLjf5Uz6ifWV37gaehNR0=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:456:1110:da3:e4f8:2557:cd4a:1a2d])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkD2vZSzxR9r8aFAAA--.48721S2;
	Mon, 14 Dec 2026 18:32:20 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH v2] usb: gadget: configfs: unbind before dropping strings
Date: Mon, 14 Dec 2026 18:32:16 +0800
Message-Id: <20261214103216.3153075-1-26031212468@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkD2vZSzxR9r8aFAAA--.48721S2
X-Coremail-Antispam: 1UD129KBjvAXoWfuFy7Jw1rJw48AFyDXr4ruFg_yoW8uw48Zo
	WxX3Z8XFW8Gr10q348trZ5GFWkZa1v9FW3tr1rZwn7ZFnIva43Aa4jvw43Zay7Zr13Cr40
	qr1IqFWxW3WrtF4Un29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYL7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E6xAIw20EY4v20xva
	j40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxSw2
	x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxVW8
	JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r
	4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG
	64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r
	1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAq
	YI8I648v4I1lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK6IIF6r4DMxAIw28IcxkI7VAKI4
	8JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xv
	wVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjx
	v20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20E
	Y4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267
	AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7sRR1v33UUUUU==
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUEEWsau3+AJgAGsE

usb_gstrings_attach() copies the string tables but retains pointers to
string data owned by configfs. Removing a string group can therefore free
data that a later USB string-descriptor request still references.

Keep configfs string data in fixed-size storage so updating an attribute
does not replace a pointer already retained by an attached string table.
Serialize string updates with USB setup, and reset cached string pointers
and descriptor IDs when bind cleanup completes.

The gadget bind callback can run during dynamic UDC reprobe without holding
gi->lock. Protect the configuration, language, string, and function lists
with a dedicated bind_lock so bind and configfs list updates cannot race.
Track whether the gadget is actively bound separately from udc_name. When
a UDC has been removed dynamically, keep the driver registered and update
the lists under bind_lock so a later UDC can bind using the updated state.
When a drop operation finds an active binding, unregister the driver before
changing bind-visible lists; release bind_lock while unregistering because
the unbind callback takes that lock.

Reported-by: syzbot+87802e8946bb3ca6c325@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=87802e8946bb3ca6c325
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 drivers/usb/gadget/configfs.c       |  243 +++++++++++++++++++++++++++--------
 include/linux/usb/gadget_configfs.h |   54 ++++++--
 2 files changed, 230 insertions(+), 67 deletions(-)

v2:
- Serialize bind callbacks with configfs updates to bind-visible lists.
- Preserve automatic UDC rebinding when configfs entries are removed while
  the gadget is already unbound after dynamic UDC removal.
- Keep string backing storage stable for in-place updates.

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -49,6 +49,8 @@
 
 	struct usb_composite_driver composite;
 	struct usb_composite_dev cdev;
+	/* Serialize bind callbacks with configfs updates to their lists. */
+	struct mutex bind_lock;
 	bool use_os_desc;
 	char b_vendor_code;
 	char qw_sign[OS_STRING_QW_SIGN_LEN];
@@ -59,6 +61,8 @@
 
 	spinlock_t spinlock;
 	bool unbind;
+	/* Protected by bind_lock and kept set through unbind cleanup. */
+	bool bound;
 };
 
 static inline struct gadget_info *to_gadget_info(struct config_item *item)
@@ -68,6 +72,7 @@
 
 struct config_usb_cfg {
 	struct config_group group;
+	struct gadget_info *gi;
 	struct config_group strings_group;
 	struct list_head string_list;
 	struct usb_configuration c;
@@ -75,6 +80,8 @@
 	struct usb_gadget_strings *gstrings[MAX_USB_STRING_LANGS + 1];
 };
 
+#define USB_MAX_STRING_WITH_NULL_LEN	(USB_MAX_STRING_LEN + 1)
+
 static inline struct config_usb_cfg *to_config_usb_cfg(struct config_item *item)
 {
 	return container_of(to_config_group(item), struct config_usb_cfg,
@@ -89,11 +96,13 @@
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
 
 	struct config_group group;
+	struct gadget_info *gi;
 	struct list_head list;
 	struct list_head gadget_strings;
 	unsigned int nstrings;
@@ -102,19 +111,19 @@
 struct gadget_config_name {
 	struct usb_gadget_strings stringtab_dev;
 	struct usb_string strings;
-	char *configuration;
+	/* Keep the backing storage stable while USB string tables reference it. */
+	char configuration[USB_MAX_STRING_WITH_NULL_LEN];
 
 	struct config_group group;
+	struct gadget_info *gi;
 	struct list_head list;
 };
 
-#define USB_MAX_STRING_WITH_NULL_LEN	(USB_MAX_STRING_LEN+1)
-
-static int usb_string_copy(const char *s, char **s_copy)
+static int usb_string_copy(const char *s, char *s_copy,
+			   struct gadget_info *gi)
 {
 	int ret;
-	char *str;
-	char *copy = *s_copy;
+	unsigned long flags;
 
 	ret = strlen(s);
 	if (ret > USB_MAX_STRING_LEN)
@@ -122,17 +131,11 @@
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
+	spin_unlock_irqrestore(&gi->spinlock, flags);
 	return 0;
 }
 
@@ -268,6 +271,20 @@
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
@@ -418,7 +435,6 @@
 	struct config_usb_cfg *cfg = to_config_usb_cfg(item);
 
 	WARN_ON(!list_empty(&cfg->c.functions));
-	list_del(&cfg->c.list);
 	kfree(cfg->c.label);
 	kfree(cfg);
 }
@@ -437,13 +453,14 @@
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
@@ -476,6 +493,7 @@
 	list_add_tail(&f->list, &cfg->func_list);
 	ret = 0;
 out:
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 	return ret;
 }
@@ -492,24 +510,22 @@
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
@@ -643,7 +659,9 @@
 	gi = container_of(group, struct gadget_info, functions_group);
 
 	mutex_lock(&gi->lock);
+	mutex_lock(&gi->bind_lock);
 	list_add_tail(&fi->cfs_list, &gi->available_func);
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 	return &fi->group;
 }
@@ -658,7 +676,9 @@
 	gi = container_of(group, struct gadget_info, functions_group);
 
 	mutex_lock(&gi->lock);
+	mutex_lock(&gi->bind_lock);
 	list_del(&fi->cfs_list);
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 	config_item_put(item);
 }
@@ -684,9 +704,6 @@
 {
 	struct gadget_config_name *cn = to_gadget_config_name(item);
 
-	kfree(cn->configuration);
-
-	list_del(&cn->list);
 	kfree(cn);
 }
 
@@ -730,6 +747,7 @@
 	cfg = kzalloc_obj(*cfg);
 	if (!cfg)
 		return ERR_PTR(-ENOMEM);
+	cfg->gi = gi;
 	cfg->c.label = kstrdup(buf, GFP_KERNEL);
 	if (!cfg->c.label) {
 		ret = -ENOMEM;
@@ -740,19 +758,35 @@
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
@@ -763,6 +797,16 @@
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
 
@@ -791,11 +835,6 @@
 {
 	struct gadget_language *gs = to_gadget_language(item);
 
-	kfree(gs->manufacturer);
-	kfree(gs->product);
-	kfree(gs->serialnumber);
-
-	list_del(&gs->list);
 	kfree(gs);
 }
 
@@ -805,38 +844,54 @@
 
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
+
 CONFIGFS_ATTR(gadget_string_, s);
 
 static struct configfs_attribute *gadget_string_attrs[] = {
@@ -874,11 +929,15 @@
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
@@ -893,12 +952,18 @@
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
@@ -929,26 +994,33 @@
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
@@ -957,6 +1029,16 @@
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
 
@@ -1228,6 +1310,7 @@
 	int ret;
 
 	mutex_lock(&gi->lock);
+	mutex_lock(&gi->bind_lock);
 	list_for_each_entry(iter, &cdev->configs, list) {
 		if (iter != &c_target->c)
 			continue;
@@ -1248,6 +1331,7 @@
 	ret = 0;
 
 out:
+	mutex_unlock(&gi->bind_lock);
 	mutex_unlock(&gi->lock);
 	return ret;
 }
@@ -1259,10 +1343,9 @@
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
 
@@ -1585,6 +1668,8 @@
 {
 	struct usb_configuration	*c;
 
+	lockdep_assert_held(&gi->bind_lock);
+
 	list_for_each_entry(c, &gi->cdev.configs, list) {
 		struct usb_function *f, *tmp;
 		struct config_usb_cfg *cfg;
@@ -1623,6 +1708,8 @@
 	int nstrings = -1;
 	unsigned int j;
 
+	lockdep_assert_held(&gi->bind_lock);
+
 	list_for_each(iter, &gi->string_list)
 		nlangs++;
 
@@ -1683,6 +1770,25 @@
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
@@ -1694,14 +1800,25 @@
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
 
@@ -1819,12 +1936,19 @@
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
 
@@ -1832,12 +1956,13 @@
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
@@ -1846,13 +1971,18 @@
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
@@ -2026,6 +2156,7 @@
 
 	spin_lock_init(&gi->spinlock);
 	mutex_init(&gi->lock);
+	mutex_init(&gi->bind_lock);
 	INIT_LIST_HEAD(&gi->string_list);
 	INIT_LIST_HEAD(&gi->available_func);
 
diff --git a/include/linux/usb/gadget_configfs.h b/include/linux/usb/gadget_configfs.h
--- a/include/linux/usb/gadget_configfs.h
+++ b/include/linux/usb/gadget_configfs.h
@@ -9,9 +9,14 @@
 		const char *page, size_t len)		\
 {							\
 	struct __struct *gs = to_##__struct(item);	\
+	struct gadget_info *gi = gs->gi;		\
 	int ret;					\
 							\
-	ret = usb_string_copy(page, &gs->__name);	\
+	mutex_lock(&gi->lock);				\
+	mutex_lock(&gi->bind_lock);			\
+	ret = usb_string_copy(page, gs->__name, gi);	\
+	mutex_unlock(&gi->bind_lock);			\
+	mutex_unlock(&gi->lock);				\
 	if (ret)					\
 		return ret;				\
 	return len;					\
@@ -21,7 +26,13 @@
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
@@ -45,7 +56,8 @@
 			struct config_group *group,			\
 			const char *name)				\
 	{								\
-	struct struct_member *gi;					\
+	struct struct_member *parent;					\
+	struct gadget_info *gi;						\
 	struct struct_in *gs;						\
 	struct struct_in *new;						\
 	int langs = 0;							\
@@ -58,22 +70,30 @@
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
@@ -83,6 +103,18 @@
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
2.43.0

