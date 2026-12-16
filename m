Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429507;
	b=5IiASMZJ8NRtt6XtZfuU79v5/I3z8ap1FC6Ka+NpASTkxIdEllUk9uNjojCpvsUYzwii
	 eXCahHsRZePZ9c6KUqqtNOH5TtWDg9DhUl0KBle80fHOTN8JcoAMQ7gIIND4wNU+w1A0H
	 4OZ9dHPM3CmbypQ4g6Qy5Ln2eMbkD9xylwfvW9FnzkQvDk5bLbQcYq+T98rkR2V1FY6J1
	 nzxQahGAm316my47Vk4H27eZM5tWkgCM97kCdEuCpWE586eYAY1Lpv0ilhE4zZ3oqhMqW
	 5z5wS9tNVVoaUbSlD1NO1WWrnFTEamNShhlEl71Dk7Rq/vAd2I6IVaVMZ5z5hnuncKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429507;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=eEdAz9Xo+UHZTjMWwY7wkz+KYF47YLlqFweYwc97DSE=;
	b=MxyjanONNi5zK1c4rcwuIXZ3rTLhRzHi0iQs/YXq6W+gwA9CPUosBRAERbXmBVqs8Zox
	 /AfgTG82yh/zV1RQ7YoHvBBTJ7J7dqiX+s4WFfy2A7L1wRR08Qb/rCuK2L/vPm90/v/C/
	 Mq+4dfBrnK+LbzIfY95NqQCeN+gwCzBjJpTYKOtV6N5w8yejW6H7Q4CqBdvhSlWAKQVOY
	 Jzrjq9b2WbtGjrZ/rb8SH32XePFnhPjFaYVdjdyZ8ksnLGMNQKCScLFFGn7XtolTeduJQ
	 v7ufSceVtM02lqeeTTfYCeAmNiQIEf6f77JogFNSBNJs9cUf65jPwpCSQAPQovN6XzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3A28606A31D;
	Wed, 16 Dec 2026 13:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=eEdAz9Xo+UHZTjMWwY7wkz+KYF47YLlqFw
	eYwc97DSE=; b=W5Nh4khYzJYQiqRIo1b04fPSALuJZn7zFiGyaIuL1Rsnlbepl2
	rlWZceqHFucVV9Zaic5I/ceaKTXp/h3aTmTL5dsBFChRRfODpgxmolIRyXWYNWHI
	C/bNpNkXv5ldLWCughEISLmyuLbyaz66c5TDZ/FLSyMDVuMBlH9vQvI44=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:4410:75d:91ea:13f2:7a96:64c3])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkAW3JLwmCJrzLxaAA--.3765S2;
	Wed, 16 Dec 2026 21:58:09 +0800 (CST)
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
Subject: [PATCH v4 0/2] usb: gadget: protect configfs strings across bind and teardown
Date: Wed, 16 Dec 2026 21:58:03 +0800
Message-Id: <20261216135805.479819-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215094111.20760-1-tkdkei@outlook.jp>
References: <20261215094111.20760-1-tkdkei@outlook.jp>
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
X-CM-TRANSID:BLQMCkAW3JLwmCJrzLxaAA--.3765S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kr4DXF17Jr1fArW8CF1kAFb_yoW8XrykpF
	WYkay5Cr4UAr9IqF4xAF1j9a45XanrAFy5Kry7tay5Xan8Aa45ZrsrKr1jkanrAF93Cw42
	qrsYgF1F9rWxCrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9m14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vEjI4l42xK82IYc2Ij64vIr41l4I
	8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AK
	xVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcV
	AFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8I
	cIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r
	1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x0JUruc_UUUUU=
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUJEWshVODKMgAAsZ

The configfs gadget string tables retain pointers to string data owned by
configfs. UVC also caches string IDs that can change when configfs removes
and renumbers strings.

Patch 1 stabilizes configfs string storage, serializes bind callbacks with
updates to bind-visible lists, and unregisters the gadget driver before the
gadget state is released. Patch 2 makes UVC resolve linked string IDs at
bind time and keeps linked string items alive while their links exist.

This series is rebased on usb-testing at 12a5f08d2df0. Patch 1 preserves the
const gadget_string_attrs array and .ct_attrs_const interface. Patch 2 keeps
the XU, IAD, and VS linked-string pointer reads under opts->lock.

Changes in v4:
- Rebase on usb-testing at 12a5f08d2df0 and adapt the configfs string
  attribute changes to its const attribute array.
- Protect the UVC IAD and VS linked-string pointer reads with opts->lock,
  along with the existing XU lookup protection.

Haoli Zhang (2):
  usb: gadget: configfs: unbind before dropping strings
  usb: gadget: uvc: resolve linked string IDs at bind time

 drivers/usb/gadget/configfs.c              | 265 ++++++++++++++++-----
 drivers/usb/gadget/function/f_uvc.c        |  24 +-
 drivers/usb/gadget/function/u_uvc.h        |  10 +-
 drivers/usb/gadget/function/uvc_configfs.c |  40 +++-
 drivers/usb/gadget/function/uvc_configfs.h |   2 +-
 include/linux/usb/gadget_configfs.h        |  54 ++++-
 6 files changed, 297 insertions(+), 98 deletions(-)

-- 
2.34.1

