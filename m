Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737040;
	b=Wm7TStM4o2TN6y1kmCJfiMZ8wGb1ADU6ZnmqEJ66i/6Oqy5bSxjjeWk3v3Nr7bLH3vzh
	 0Xf+SY8d+3C7r0P+SsH74VwaQ6fQp8Zl7B7ejRvf4sYSa7ECfmb/9NZZQc28gtq3vYPoi
	 +etr0UwStnPSNUuw6FYCfKq+Ja6ImDZyCdTGrzk0Ak5NchbwWrBrMnf3qLDjtGGvLZ+MP
	 4M0jeILOLtIbIGNWMZDJdnznaES4W6ZC7IW5s1u39CEulA/yvb+hkyLpG1VkcM5kT18VA
	 UF0HI7dGF0fELkIcbLFnttgXacblv8QxGybficvGDbBg9S8VmAcvO+33VGmGH9ncJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m3utOoGYakVj55FaMIG9mc9/YIKCy1fcsvKQ+MXyr+s=;
	b=ArSG6nC7Jy7j4tKGHMwGR61CaAs78ke9kQc/70GERKDZzQvzT5dxQgdLNsDQG+mXit1J
	 v9YFEqFKUE/qy0zQifuZKb/6rkhe1QQQuFxX+tK/TygrXN8R+SZm3/F5svJHjD6QTQGxn
	 riSeYKRVbEjO/0o9iPjIy1JAqcWpwEQxXhQE37Y3kK94qs84MxSi/LGbs1+yRpem3cLwo
	 h9JZfpVW7+pIK0UNRGFvWuXY61gsePaXhj0O5I3ikYXJYQw3l3dzA7cLfn7lbYXilWw67
	 m+DG60iYJpqnbxAnxRZ4GGTO0Eo7AlbIl2FgxdxWXTpiImgVntSv3eyKNZuLdul0/Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QV6AdpxC;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D852F606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 13:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D852F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QV6AdpxC
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so2775484a91.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737039; x=1797341839; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m3utOoGYakVj55FaMIG9mc9/YIKCy1fcsvKQ+MXyr+s=;
        b=QV6AdpxChNJ7/hkwyAApM4Q2Z1q/CoKl0FOxALaq3PBfgKH5uOfQaYILpLOVJXhh+z
         17IUpOZXDnK+CcForRvtqRfW27TeX6dZrx4iv4ay+CCrfZWjeKrdd78a69dMp8/JEbq9
         rJCnU48TPmolt3evnBv/MF8EmtXHI1NuNCI9hbjLdCkjeEoTys+6x5QTSwxDEY5b7I/x
         7EPAdeu8Y5axIcYP5iySHvBnXAmWLKnf05RQLGyg7/rslE8n4SAH8J8Z8Ag827KqmquO
         IIzjeJjfAz+23Ty63fjsWPRYp8uhDUsK6YiQb/xDTCdJ7JIMWWwkC/IttUidyYfR0HHh
         0Vag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737039; x=1797341839;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m3utOoGYakVj55FaMIG9mc9/YIKCy1fcsvKQ+MXyr+s=;
        b=SDxlQWcoE6et+QJzCZ8zciu81jNmV08zPStlPs9v4I0XwE3VSHTn3RLURGsY6CU/GD
         iH/TkmKzYGI1DlBH63xHzBkDzclM+yC9evgIoDIU8oVrozWzCUJGKyOk1cSVuUo8HX5M
         XZiazdjJrFXxV/MS9r9wKd2/UhZh9cTOAi+mLFB+PfI/IfRTItQhNXGG8poSvR2/RG4J
         JE8zcFJzX0/PKYmuUdS5fA54ChKKqMOoHDscv0t5JbOOZewT1VFII1my1d4e9hOD1M2e
         L08tp/nR9ICTA+ecHAp+8nsOv7fhBGJ1xIptC+d9QQ4m9ALmpK7Ls3XBD8J4CcaS/HV2
         V3LA==
X-Gm-Message-State: AB4q+uGr+obaY3SEpbYiijRTRPFLndLWlOXMiaeAfiZsLLA1LQxGVU2D
	rD4ByKtPkXDkeCNZRPW9qTGwwEni3qONUIamjPg/ymFGtsdpIOPPt2rI/fbhlQ59zwk=
X-Gm-Gg: AZFdTZfFjxzWB5cuwZfwfkdMw/F97hsGx27sIbFmg/XAMsnOzLAbJwDG5lUdAuRrhKY
	0ZgqlrtU33HF7X3Gw0StEyYs0AkblE+UIhiZPt2DRXDy226pW+S+DMgiEDHVQV7sHsNSl0T+ws+
	Zv6IkfqoP7QClTtoq3ep0vm6cuxjHrriznSn1guE1tbYM4UKHXL5FiBYkNf5j70XxzgTgYsxXZU
	Yzgij6yLbHTTwxTY0shod/3a6UVJgBcrhCkkebr6gzezOGxcRL+xtJMZY8St3J5YUaaSK4Cpu+7
	WuKDYrJD0Atw44TADyhImMCM7FBX1eWR+ZBVOaShnaiQhfci8qR0gV8kIgEyoSQvegQZqveEIo6
	kBGlszKURQzolqw7cp75RQTAY3jmhXGKb+5rRnXfVRyxdrdT/LfPv+1tNF0EcaHlxuEzNvnBPJE
	JZntuCDlWI5XWasHVQ4OternRgNMQ8wzzRBoaJEtIhtD8VidXVARb92gAnYCF5j/NDE4GnSJ+cy
	1sHJr++hPBSDpxol2JYd9dFhDp/815fCe/+TrXvViituDX66/hbPdVdHJgL6/WNUg47RO4SpBnE
	5Wa6VqVr5bwJTVi7HMA38VgH3fkhYTgGBqg=
X-Received: by 2002:a17:90b:5630:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b5e06c0621mr12930226a91.64.1796737039070;
        Tue, 08 Dec 2026 05:37:19 -0800 (PST)
Received: from send-gmail.eml ([186.244.214.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdc7e66sm4367836a91.11.2026.12.08.05.37.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:37:18 -0800 (PST)
From: Shuaibo Sun <shuaibosun1@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Ruslan Bilovol <ruslan.bilovol@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: f_uac2: free feature unit descriptors on error paths
Date: Tue, 08 Dec 2026 21:37:12 +0800
Message-ID: <e932cb12e53b482dafadb637cad53df8@gmail.com>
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

Signed-off-by: Shuaibo Sun <shuaibosun1@gmail.com>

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

