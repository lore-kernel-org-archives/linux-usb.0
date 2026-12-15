Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320844;
	b=ExZdjO91l7VbW82a4HXgiyR6HGAEy1qTgH5L1/nhQJWiyFrbKJAX6NaL2FY+SmjDfwur
	 8Iczt6Bhf57GkCvC9PTypHgZ5yluFXYJ21j/RbbGzmtoZj9plnNblPKqEd2G4dGj15OkJ
	 Mu0852WwHAxpXtzeYaWnPEz8/lyOA3ar08KwKkJx0Sb4/KkvV9Um1FlA6MsBsTwMdDd7B
	 4ab6QWmflLmU3t8ubxxXMV/WYyOqIvc596jLekjkVtch3EH5kQNUsHlVysbRwdYE9dcWX
	 YF4ZMHg3SU2nhupaGe1clagc1/KVpgRnQG6tXo8q1E69x0XNs6ULYK1v/B1Vos+sEpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320844;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=bcXAICMf3MTcs93XSfGz1n1h8KcBSkgbjX76qorqC9k=;
	b=pkTyN6FYBm64tfw6enESSypvbCLexay2hT8OqCktrJm82uGG9ziZbuDfPyYW4Z5VL2Jp
	 XANau7vZJmRhgwJDBRVxy59PahQxsm7i9TlUwh/WkATulDaFoY0+a5VCAwyVagVgv6sl4
	 /NuB3Tf+jqBkYkv3xlQK59zykUJlHE3lZJzML0lQOiVLuHeapVe7kv4atw2QZwj5afg3S
	 tE9Uzm20fgvr6v6bQFEvIK8rgsBk7ova2Colp8od8Ci8jhjm2fcldwOe3E2rZHsr5x6Y7
	 vbF0bvbn2apk0GDm0jsn/Y/0C5bI/qGvNoTc8BaACw4Qtj2eLpwQxG0YcZn9X8Qtisw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C811606A31D;
	Tue, 15 Dec 2026 07:47:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C811606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=bcXAICMf3MTcs93XSfGz1n1h8KcBSkgbjX
	76qorqC9k=; b=GopQQNBXhW4Bq4mid0Q8fD60XAuTh8wz7nnB71eShlD1RkeKks
	pGU4Y0VNnOMOL7Ad7Y3N7v8QrrTftH1cq8yxep1+MPh2e5Fljs8IJbiXr8U68sHr
	uzZBy967pLUepYnDIHX6KM/MBmPrwf4zO4qI+LrydWQ9+/bIQERrLaWaY=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [2408:8670:ae1:0:54eb:1022:4e6f:51d4])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkAGKpB48CBrpSJMAA--.58644S2;
	Tue, 15 Dec 2026 15:47:05 +0800 (CST)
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
Subject: [PATCH v3 0/2] usb: gadget: protect configfs strings across bind and teardown
Date: Tue, 15 Dec 2026 15:46:59 +0800
Message-Id: <20261215074701.2410546-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214152141.35250-1-tkdkei@outlook.jp>
References: <20261214152141.35250-1-tkdkei@outlook.jp>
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
X-CM-TRANSID:BbQMCkAGKpB48CBrpSJMAA--.58644S2
X-Coremail-Antispam: 1UD129KBjvdXoW7JFW8tFyxtFWkKw17tF45Awb_yoWDKFb_ur
	92gryxWr1xA3s5Ca17KFnYyr47Aa47u34DX3Wv93429347ZrW3Ka4vgr9F9w17ZayxKFyr
	ZrZ3CwsxWF1IyjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb-kFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr
	0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVAC
	Y4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJV
	W8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lF7I21c0EjII2zVCS5cI2
	0VAGYxC7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVCYIwCF04k20xvY0x0EwIxGrwCFx2
	IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v2
	6r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67
	AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IY
	s7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr
	0_GrUvcSsGvfC2KfnxnUUI43ZEXa7VUj1SoJUUUUU==
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUIEWsgA2B14AAAsj

The configfs gadget string tables retain pointers to string data owned by
configfs. UVC also caches string IDs that can change when configfs removes
and renumbers strings.

Patch 1 stabilizes configfs string storage, serializes bind callbacks with
updates to bind-visible lists, and unregisters the gadget driver before the
gadget state is released. Patch 2 makes UVC resolve linked string IDs at
bind time and keeps linked string items alive for the lifetime of each link.

The configfs synchronization is carried by patch 1; patch 2 contains the UVC
string-ID changes.

Patch 2 builds on the UVC string-ID lookup changes in Vineet Thakran's
patches 2/3 and 3/3, adding configfs dependencies to keep linked string
items alive until their links are removed.

Changes in v3:
- Split the configfs lifetime fix and UVC linked-string ID fix into separate
  patches.
- Serialize bind-visible configfs list updates and unregister a remaining
  gadget driver before releasing gadget_info.
- Keep linked UVC string items alive until their configfs links are removed.

-- 
2.43.0

