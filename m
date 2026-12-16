Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429514;
	b=r8LTH20WXRSa564fb0wLoDSQ60JJlXwHIXJ9BWQDPMWOLiXi1fSfUqJMOd0UEvrRh9xQ
	 Vt4oZO98XqTtZfDbh+DiZuZ/6ya+S5+vjZsMdkvIquGqUW/+VYRInKZRERfgm7tTS5ld3
	 aT1qQOTY6Dr0cVzLL7eg5jZiQAAbYJTXlthu+WzZm/tFzusYANv2iIM8gdGpXuiNe1HfI
	 au04m+CqHdL0C3NOpmzVtgqTxPDFBg948ANjvyCSJoJM/GqQIU6AXHzdLBgSfy0k+5H5H
	 ZjTrQLSZuk45J3c99sjRnKGVEBGH+ap5inx/M96X7nkYcinGdDKteoCApg1aDgyfNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429514;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=vh8U0g2F/IekkoaWawAj7ZjaSjTKQo+bE6BxEnKCAsI=;
	b=IBsTTgJOgYybLD7lvhcbOvp9A3oSLSj5Xa5VLYCzNMFsugZ3mCW2NnC9KLGQVeSA2gHf
	 rDMHSLVDxRbwmfvOCDaHketEkzmDPwzwootfpqoM6eiFkBZGZf2zb7mdPYLP9qKBQE7TA
	 DLsjLdpc3U+vOBg2wWgvhUaUIzsTQr/fiofSHXV2/XiHXfDzwiBe0dTG3sBpdG3xj44fm
	 9eTorUz/iOvEfM7mfBUTQwex9myKfhmi48VO6xnJimafNoNC/G2Yf/1ypzY+MwRVswoc+
	 IaqzWGbnXX3NF6UUQj/1ubqjxDWvppDMlNql/XjRnv6e5Cg7iCKRxGo/6ech75WjkIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71556606A682;
	Wed, 16 Dec 2026 13:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71556606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=vh8U0g2F/IekkoaWawAj7ZjaSjTKQo+bE6
	BxEnKCAsI=; b=NPEKfECDRU8CKl/TTWLwkV/T9w404mIlRNKsp6sjwNHAmbpe4q
	DZCa2yiLvIap8a/w5p/TyD/sgEkjiOjFOOyGQw3KHe9rdJCIwPl/oyTTg6NHmVl0
	yYGeV8QR1t/ajOZNn6vQVq4bS4zHWDTcIeGuv68UALRaytYc38x5xtC/s=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:4410:75d:91ea:13f2:7a96:64c3])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAW3JLwmCJrzLxaAA--.3765S4;
	Wed, 16 Dec 2026 21:58:27 +0800 (CST)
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
Subject: [PATCH v4 2/2] usb: gadget: uvc: resolve linked string IDs at bind time
Date: Wed, 16 Dec 2026 21:58:05 +0800
Message-Id: <20261216135805.479819-3-26031212468@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkAW3JLwmCJrzLxaAA--.3765S4
X-Coremail-Antispam: 1UD129KBjvJXoW3JF4kKw15Kry3JFWDCr15Arb_yoW3XFy7pF
	4Yk3y5urW5AFs0gFWUWa1kZryakanrAa45Gryxtan8J3sxCFyqvrnrKr15CF13AF97Cw47
	tFsYgryYvw4UCrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmm14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84
	ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1U
	M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64
	kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI20VAGYx
	C7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVA0IwCF04k20xvY0x0EwIxGrwCFx2IqxVCF
	s4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r
	1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWU
	JVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r
	1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1U
	YxBIdaVFxhVjvjDU0xZFpf9x0pRv38nUUUUU=
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUJEWshVODKMgACsb

The UVC function and its extension units cache the IDs of linked configfs
strings. Those IDs can change when another string is removed and the
remaining strings are renumbered. A later UVC bind can select the wrong
string or index past cdev->usb_strings.

Store pointers to the linked strings and read their current IDs while
binding. Protect pointer updates and all XU, IAD, and VS pointer reads with
opts->lock, and keep each configfs string item alive while its link exists.
This prevents stale IDs and dangling pointers when links and string items
are removed concurrently.

The pointer-based string-ID lookup follows Vineet Thakran's UVC patches 2/3
and 3/3. This patch adds configfs dependencies to keep linked string items
alive until their links are removed.

Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 drivers/usb/gadget/function/f_uvc.c        | 24 +++++++------
 drivers/usb/gadget/function/u_uvc.h        | 10 +++---
 drivers/usb/gadget/function/uvc_configfs.c | 40 ++++++++++++++++------
 drivers/usb/gadget/function/uvc_configfs.h |  2 +-
 4 files changed, 49 insertions(+), 27 deletions(-)

diff --git a/drivers/usb/gadget/function/f_uvc.c b/drivers/usb/gadget/function/f_uvc.c
index c7ce2ce1d5..fd534d0714 100644
--- a/drivers/usb/gadget/function/f_uvc.c
+++ b/drivers/usb/gadget/function/f_uvc.c
@@ -781,9 +781,8 @@ uvc_function_bind(struct usb_configuration *c, struct usb_function *f)
 	 */
 	scoped_guard(mutex, &opts->lock) {
 		list_for_each_entry(xu, &opts->extension_units, list)
-			if (xu->string_descriptor_index)
-				xu->desc.iExtension =
-					cdev->usb_strings[xu->string_descriptor_index].id;
+			xu->desc.iExtension = xu->string ?
+				cdev->usb_strings[xu->string->usb_string.id].id : 0;
 	}
 
 	/*
@@ -798,14 +797,17 @@ uvc_function_bind(struct usb_configuration *c, struct usb_function *f)
 		goto error;
 	}
 
-	uvc_iad.iFunction = opts->iad_index ? cdev->usb_strings[opts->iad_index].id :
-			    us[UVC_STRING_CONTROL_IDX].id;
-	uvc_streaming_intf_alt0.iInterface = opts->vs0_index ?
-					     cdev->usb_strings[opts->vs0_index].id :
-					     us[UVC_STRING_STREAMING_IDX].id;
-	uvc_streaming_intf_alt1.iInterface = opts->vs1_index ?
-					     cdev->usb_strings[opts->vs1_index].id :
-					     us[UVC_STRING_STREAMING_IDX].id;
+	scoped_guard(mutex, &opts->lock) {
+		uvc_iad.iFunction = opts->iad_string ?
+			cdev->usb_strings[opts->iad_string->usb_string.id].id :
+			us[UVC_STRING_CONTROL_IDX].id;
+		uvc_streaming_intf_alt0.iInterface = opts->vs0_string ?
+			cdev->usb_strings[opts->vs0_string->usb_string.id].id :
+			us[UVC_STRING_STREAMING_IDX].id;
+		uvc_streaming_intf_alt1.iInterface = opts->vs1_string ?
+			cdev->usb_strings[opts->vs1_string->usb_string.id].id :
+			us[UVC_STRING_STREAMING_IDX].id;
+	}
 
 	/* Allocate interface IDs. */
 	if ((ret = usb_interface_id(c, f)) < 0)
diff --git a/drivers/usb/gadget/function/u_uvc.h b/drivers/usb/gadget/function/u_uvc.h
index 3ac392cbb7..dc2ec6bc7f 100644
--- a/drivers/usb/gadget/function/u_uvc.h
+++ b/drivers/usb/gadget/function/u_uvc.h
@@ -83,12 +83,12 @@ struct f_uvc_opts {
 	struct uvc_descriptor_header			**uvc_ss_streaming_cls;
 
 	/*
-	 * Indexes into the function's string descriptors allowing users to set
-	 * custom descriptions rather than the hard-coded defaults.
+	 * Strings linked by the user to set custom descriptions rather than
+	 * the hard-coded defaults.
 	 */
-	u8						iad_index;
-	u8						vs0_index;
-	u8						vs1_index;
+	struct gadget_string				*iad_string;
+	struct gadget_string				*vs0_string;
+	struct gadget_string				*vs1_string;
 
 	/*
 	 * Read/write access to configfs attributes is handled by configfs.
diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a7..547e824935 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -1112,6 +1112,7 @@ static int uvcg_extension_allow_link(struct config_item *src, struct config_item
 	struct config_item *gadget_item;
 	struct gadget_string *string;
 	struct config_item *strings;
+	struct f_uvc_opts *opts;
 	int ret = 0;
 
 	mutex_lock(su_mutex); /* for navigating configfs hierarchy */
@@ -1125,7 +1126,15 @@ static int uvcg_extension_allow_link(struct config_item *src, struct config_item
 	}
 
 	string = to_gadget_string(tgt);
-	xu->string_descriptor_index = string->usb_string.id;
+	opts = to_f_uvc_opts(src->ci_parent->ci_parent->ci_parent);
+	/* Keep the target alive while the configfs link exists. */
+	ret = configfs_depend_item_unlocked(src->ci_group->cg_subsys, tgt);
+	if (ret)
+		goto put_strings;
+
+	mutex_lock(&opts->lock);
+	xu->string = string;
+	mutex_unlock(&opts->lock);
 
 put_strings:
 	config_item_put(strings);
@@ -1148,9 +1157,10 @@ static void uvcg_extension_drop_link(struct config_item *src, struct config_item
 
 	mutex_lock(&opts->lock);
 
-	xu->string_descriptor_index = 0;
+	xu->string = NULL;
 
 	mutex_unlock(&opts->lock);
+	configfs_undepend_item_unlocked(tgt);
 
 	mutex_unlock(su_mutex);
 }
@@ -3494,18 +3504,27 @@ static int uvc_func_allow_link(struct config_item *src, struct config_item *tgt)
 	}
 
 	string = to_gadget_string(tgt);
+	if (strcmp(tgt->ci_name, "iad_desc") &&
+	    strcmp(tgt->ci_name, "vs0_desc") &&
+	    strcmp(tgt->ci_name, "vs1_desc")) {
+		ret = -EINVAL;
+		goto put_strings;
+	}
+
+	/* Keep the target alive while the configfs link exists. */
+	ret = configfs_depend_item_unlocked(src->ci_group->cg_subsys, tgt);
+	if (ret)
+		goto put_strings;
 
 	opts = to_f_uvc_opts(src);
 	mutex_lock(&opts->lock);
 
 	if (!strcmp(tgt->ci_name, "iad_desc"))
-		opts->iad_index = string->usb_string.id;
+		opts->iad_string = string;
 	else if (!strcmp(tgt->ci_name, "vs0_desc"))
-		opts->vs0_index = string->usb_string.id;
-	else if (!strcmp(tgt->ci_name, "vs1_desc"))
-		opts->vs1_index = string->usb_string.id;
+		opts->vs0_string = string;
 	else
-		ret = -EINVAL;
+		opts->vs1_string = string;
 
 	mutex_unlock(&opts->lock);
 
@@ -3524,13 +3543,14 @@ static void uvc_func_drop_link(struct config_item *src, struct config_item *tgt)
 	mutex_lock(&opts->lock);
 
 	if (!strcmp(tgt->ci_name, "iad_desc"))
-		opts->iad_index = 0;
+		opts->iad_string = NULL;
 	else if (!strcmp(tgt->ci_name, "vs0_desc"))
-		opts->vs0_index = 0;
+		opts->vs0_string = NULL;
 	else if (!strcmp(tgt->ci_name, "vs1_desc"))
-		opts->vs1_index = 0;
+		opts->vs1_string = NULL;
 
 	mutex_unlock(&opts->lock);
+	configfs_undepend_item_unlocked(tgt);
 }
 
 static const struct configfs_item_operations uvc_func_item_ops = {
diff --git a/drivers/usb/gadget/function/uvc_configfs.h b/drivers/usb/gadget/function/uvc_configfs.h
index 9391614135..8d9bfb70cf 100644
--- a/drivers/usb/gadget/function/uvc_configfs.h
+++ b/drivers/usb/gadget/function/uvc_configfs.h
@@ -181,7 +181,7 @@ struct uvcg_extension_unit_descriptor {
 struct uvcg_extension {
 	struct config_item item;
 	struct list_head list;
-	u8 string_descriptor_index;
+	struct gadget_string *string;
 	struct uvcg_extension_unit_descriptor desc;
 };
 
-- 
2.34.1

