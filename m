Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351060;
	b=aW0KMPk8GIBfIS3lzyRqLDYzLNcy12hgN5Ib6pJq/Wmuh/XG8DtoNGg3uZbSsydwks/8
	 +pv5ZgmzmGCHO7IwQS4Lb3gdjm8gQe9jX6TzTCFX7gevYTouS3l0OkWLnjxwEEdnC4oyu
	 INpxFc5jKVVqK1wfGSxwhITev5xlVP4IFMv/X0/8MgVeqbNMrNYbuevSBE49gFiGNsy9g
	 RykBFUdJWNui1gXjzJnaY3Dup4Jh/pWYnaK64o6IuVe68JLdm1z9V16HM2LrpkLTzNBZc
	 M+mYiscooTd1DPv9LWkGmWRAZU6FtQxX3NNoDZkSkxv4UI9f8SjeZAVnkXuL+21eu2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351060;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Kz51uXlHcbXJVAfGKXv++bEYu3TWqXKtr+25tmlkaNU=;
	b=SCZW8T1U0+4uPNvWBqobOWFYheoYbX8hTLvJG9q2A5wOfFhPQ0Pv/BNBmUhAItxj2WcF
	 lqO3kKUilhUqk5MVMixB8vmi7Sr5mlRFb4Whj5pLz7Ovb8d1rtg3T7qUY3ZhpSK/wEN5T
	 DSQ1OKVOfhBVd2kfAue9CuSt7QIXIrSSH38Y6I2aWhNUdspbtYppIMwzWcNEBsnncmuVU
	 R7r6G7dKQz1adCsEK/ur35ScuyX7SOJqYLsx/AvJ5+rudW6MwY0ELHB8wPDA3oMjNv3AF
	 BDFio6L7RkeGkHX0I7PH46oluK4/NosLQQvp8BYhoa3XskHvlcNb+RY6+5MYwmWFE8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gZw8yU8u;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFB0606A322;
	Fri,  4 Dec 2026 02:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFB0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gZw8yU8u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Kz
	51uXlHcbXJVAfGKXv++bEYu3TWqXKtr+25tmlkaNU=; b=gZw8yU8uhzGohcuAOZ
	OV1Zg0jvryOlNC+jLb6trPWlGyV6ovfmwerO7Eq5BoeQBUq0NTjaaXprcx+VpwiV
	BExfGmbxW7jImlsLM+6sZyG2uDxqZN3BGCC8x0Tim6A9kkNfjp5j2a2JcMd81pi4
	Hx5RHMyZEIgDSUwZDR02qR3y4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3f6NDJBJrAw_eLQ--.51175S2;
	Fri, 04 Dec 2026 10:24:03 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] usb: dwc3: qcom: use IS_REACHABLE(CONFIG_USB) for hub speed lookup
Date: Fri,  4 Dec 2026 10:24:00 +0800
Message-ID: <179635104069.74470.7311513117268429199@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wD3f6NDJBJrAw_eLQ--.51175S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw17Cr4Dur1rGryUJr1UJrb_yoW8KF43pa
	yqgryUCa4kJF40vr45AF1kZFyrKwn0qrWUWFWfJayqvF1fJa13AF1UKa4rJr9xJF97Gw42
	9FWkXwsavay3JaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEl4EXUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gN4QWsSJENiJQAA3N

The Qualcomm DWC3 suspend path needs the attached USB2 device speed when
selecting wake signals. The normal and legacy drivers both bypass the
host-side query if USB host support is modular.

Use IS_REACHABLE so modular host consumers can make the query without
introducing a built-in reference to a module.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: c06795f114a6 ("usb: dwc3: qcom: fix gadget-only builds")
Fixes: b958b03c82d2 ("usb: dwc3: qcom: Snapshot driver for backwards compatibilty")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built both dwc3-qcom.o and dwc3-qcom-legacy.o on x86-64 with GCC and
W=1, USB=m and USB_DWC3_QCOM=m. With the same configuration neither
object referenced usb_hub_find_child before the change; both referenced
it afterwards. No USB suspend or hardware test was run.

 drivers/usb/dwc3/dwc3-qcom-legacy.c | 2 +-
 drivers/usb/dwc3/dwc3-qcom.c        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/dwc3/dwc3-qcom-legacy.c b/drivers/usb/dwc3/dwc3-qcom-legacy.c
index 189f5447aa786ce1e9ee89dd6efa215f3e956a5c..47a0f717fd53e49ecb966949b913b7c2fbaea59b 100644
--- a/drivers/usb/dwc3/dwc3-qcom-legacy.c
+++ b/drivers/usb/dwc3/dwc3-qcom-legacy.c
@@ -328,7 +328,7 @@ static enum usb_device_speed dwc3_qcom_read_usb2_speed(struct dwc3_qcom *qcom, i
 	 */
 	hcd = platform_get_drvdata(dwc->xhci);
 
-#ifdef CONFIG_USB
+#if IS_REACHABLE(CONFIG_USB)
 	udev = usb_hub_find_child(hcd->self.root_hub, port_index + 1);
 #else
 	udev = NULL;
diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index a2608416e04ecb8d3421421082ddbf7cae582de5..6501c00090c886b333599c0fee4dc919c16f2b68 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -240,7 +240,7 @@ static enum usb_device_speed dwc3_qcom_read_usb2_speed(struct dwc3_qcom *qcom, i
 	 */
 	hcd = platform_get_drvdata(dwc->xhci);
 
-#ifdef CONFIG_USB
+#if IS_REACHABLE(CONFIG_USB)
 	udev = usb_hub_find_child(hcd->self.root_hub, port_index + 1);
 #else
 	udev = NULL;

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

