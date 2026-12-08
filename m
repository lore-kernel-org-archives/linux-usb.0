Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736739;
	b=SiRjzVKA9FzxlDg+vY4v5nt0ibllNo2JXFBLnPJOJ9JP1zzzXLXMD7F2iJ8Vgwk8uC4L
	 m208ZC2D/5eavDtmb25pyAM0VNAb89yAiwVVOdZMRbkK1Plg+Rzs9xWaZ9dcO/1k6tx5X
	 WkjUfBKr3Rjj9HOzVBbHYtpjvQ2CvgWdFEYORH2ztbSdWBn8vV75s/FY6INCcSe4+fQgR
	 1c4BqRgW7otyz7pp92QHzAiyxJSkQRyQg/pTPcirOEfuNKFp7WQboG1garanFjGRO4klz
	 MhBPAIO0S2H3aS26Bdu+c4bxpRFEJenGhSmY9M/Z1kRDNslhnBIe74NanOmU6Vs6N1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736739;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IqWmR1RNV6GrLoFEp2i7NTxr/Fxy9BXfAE+mRPnfkak=;
	b=FPmRE8yUpHybXFz+kI3Qck+dzysG42f1AE78E6a+4hEHSe7KWlpkom23JwUwyF9mVvKx
	 ivAY2Jr+3IIFtbVm1eaHIbBF5g/o5RLeHXX25pJAhlXSDhwc+yK1rZCfLbj6wWQ0e2Oix
	 VcbEzqy4Yz3cdmjt7XoYQficB49/kVZ30i787/NK4WUKVMdJIGtRbgxymFTf3fuKPY4WX
	 wbysAw5kF0yCpVMnQ8NmELaFpLSJUoPRHT9oAv44k0JvzG49F7DgKHXlZloC5DK28Ek67
	 A4XrMt7KOsKk/GmdFaAoWwZoaScBAXr9tjvYp0dKNQzDqvmC37PylRQiCY17CXk1Ppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=yvUp8UPk;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F9C606A31D;
	Tue,  8 Dec 2026 13:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=yvUp8UPk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796736728; bh=IqWmR1RNV6GrLoFEp2i7NTxr/Fxy9BXfAE+mRPnfkak=;
	h=From:To:Cc:Subject:Date;
	b=yvUp8UPkpX2upE32E64AK6fFkyNumm7uI+/+E4mzPBjdgScXHv5ZxZ8BWklOnSZBg
	 8OqiEE2inZFcX9HuA79GyfIM7Yj7awYz5ZWe6YTnEOGd7yNqzv7CvBkhe08jlNdDg/
	 kwfXFw6paV2hCop70sZRpJFAQ42ePPQgzlgPEQgY=
Received: from [192.168.1.6] ([2409:8a44:2e13:3c30:11dd:150d:8781:5f0f])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 806A6625; Tue, 08 Dec 2026 21:32:06 +0800
X-QQ-mid: xmsmtpt1796736726tkrs43xpo
Message-ID: <tencent_6825E32658DE6A4B2A326DD1F51282108606@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5tanRZ0lUQeLZwDlwWD8iOI8DnPlJFJDIRX7ZXlQfoaSgFwTJ4N
	 GKYcNdFyvsVSCkV73TJYhgXHrB+obyyB23E7i6+sREFr4avybKAGet+wEhTYX76ANRMf7MQac/w3
	 nzV2YEuIuBUQz/gWOh8YYBPTBVTOW5OlV5mO4E1HC63NsIuFn9r9/LT6sm9FkwBAwmsEsYZjjQxE
	 DZz5jVj2WieDRS0lvU44X2hTFEMJZoCOov4SXBsL7wKWUZD8sZKfCOOBGgad73hHsKB0iXYgyhhC
	 gNJKJkaCmFv29p1uHbHF/EijsuHloB/o3OT4KM3p8sUqkTLxtJ25i3sv32BNqC9GVSuLnTpSJntJ
	 imdr3XUlA3yyppj8mMNPdM9Q19z/b2yjcEFRvlg6bgJH1ZWD4LV/sotjLK1s7QFJ6KMYMibIARwb
	 XHhnD92ymD//o0j/z7d0g25fic6+KL7cSs+TA/ooiFYaGg/a0MpsT7CjZNC/4C684h7BMgOnXDCP
	 VJeGdM+qNmD5PIffAQw6Y0e+YiTOlTMUtP2BY0ENYJegrOkYurpp8RASSTp53KKHvKl1URgv49oq
	 Bx6qjpFj9itpxYjvwlgGDGOfrKpCCfWrMxL/y3SfYUaYtt9dVSWAaJKL9wp7As6pKRrfsxuXmCAD
	 KS7UKOpE/ydAIsI44Q+EQxKgk21niYJRTIsdLCuwrq+HnP2qU2V3WmeLOu5tYpGzmD+CWXoagyvM
	 GXcWw4oI/OnqIMYHp7Ca0BnsnhU/ykbaxt64oLuY6dAeXsjpkc51B+dqKHtVgs/p44UOc+hNcfHG
	 UnU4j6ezGBV0b1PmmakO+anfx/kXjHwB7saacJp1E0xXm9BNZOuerCUS/Eird0Ud++b93QocKoNn
	 ezV1aVRxZ82K6jZd6IiGQPxc2iQjFaOmo3LP5fJMKt8VX3/5z523uslO2Hf7tg1pf7affJQT/a8+
	 JA41hgGehralusXMbeO/NMmmBEMDTPbjNSv548Bte+jHp1ByrivIPsES87COyC8ju99icI9IX8fP
	 JkPniw01lxzutfT/GrfGWZHCeR36zxPMahcfq2O5oUyG18pQL73dley2Crxp6kGNK8JPNNnQja1Z
	 TTtnbOBW1paP5AajJJ7/Mzmbhu3lO2CGRFwJUZ
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Shuaibo Sun <2145290969@qq.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Ruslan Bilovol <ruslan.bilovol@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: f_uac2: free feature unit descriptors on error paths
Date: Tue, 08 Dec 2026 21:30:53 +0800
X-OQ-MSGID: <5919bcfbfa3941cb81101f415ed74115@qq.com>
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

The six set_ep_max_packet_size_bint() failure paths in afunc_bind() return
directly, leaking the feature unit descriptors allocated earlier. Jump to
the existing err_free_fu label instead.

Signed-off-by: Shuaibo Sun <2145290969@qq.com>

---
 drivers/usb/gadget/function/f_uac2.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)
diff --git a/drivers/usb/gadget/function/f_uac2.c b/drivers/usb/gadget/function/f_uac2.c
--- a/drivers/usb/gadget/function/f_uac2.c
+++ b/drivers/usb/gadget/function/f_uac2.c
@@ -1207,42 +1207,42 @@
 					USB_SPEED_FULL, true);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &fs_epout_desc,
 					USB_SPEED_FULL, false);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &hs_epin_desc,
 					USB_SPEED_HIGH, true);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &hs_epout_desc,
 					USB_SPEED_HIGH, false);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &ss_epin_desc,
 					USB_SPEED_SUPER, true);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	ret = set_ep_max_packet_size_bint(dev, uac2_opts, &ss_epout_desc,
 					USB_SPEED_SUPER, false);
 	if (ret < 0) {
 		dev_err(dev, "%s:%d Error!\n", __func__, __LINE__);
-		return ret;
+		goto err_free_fu;
 	}
 
 	if (EPOUT_EN(uac2_opts)) {

-- 
2.43.0

