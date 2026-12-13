Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164279;
	b=nQvpAV3bSDUI8ijVo8V1w7iSYOjDZJoLAaloL/OYCRDeIrQfQeJccro4bf+LzmL62JtS
	 7f+fnfRAgE8RaWdGaR31TBMvuZVScGcQbNdaoRsU9hw90w1iS69o3nH7QpuHYyv6uYp46
	 VA2Qk4YL4zKbhZY8IhLPxLGyzgDXe6N9L9ABmZP8R4jAbDFtGfCtDALFFBUYDU2+bkUro
	 QFbYC9NZ73tNIgoBVM9QCnabemdKVKzA3GTOu3omorW4eW/I52LNkHxaxAZ5OyoyM5PLi
	 RWIy31DB9yZe9YAtCJ3KqPf5ELdsBiE0AuzorK8MSif/DQMIE1COgcTWLhoJ4ETKklA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WWxDaSLBQOvpovSwqeu0bwQzEMX/rliIMpur2X7pkZw=;
	b=sKd778+JTMU/0LbFO8JBtM8gy3V6ZZwwkbU/iDB5zZvGOWYvaPfqYZiySnnj3U7mTlnf
	 fBFHRwcIdXrqqXZlhVGfcLufcfS7kI+CTgy5b3Gyn61tA4jJDRgj57zKUr64lsM+MOtc6
	 qRZkVdhIh8XnOqubu2hUmmtb/Pqo2bK6AP91xHgkAK5AI+A2Nslt6Tg57HqXm9RYhp3X6
	 cc7zhVkHoo9FnePe+BNpz2zmbVHadMqh20ArOrK9id1AFwyLjS30aDVE4GRTJBSF0UgEw
	 uCAZ630m+/AWzN62wcPqmCUj3J5aTcb2DsfJEvxrBt1OmQLZFoywx7iHvKltMKQ+24g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwVAXX6c;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14004606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14004606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jwVAXX6c
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so3339838eec.1
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164278; x=1797769078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WWxDaSLBQOvpovSwqeu0bwQzEMX/rliIMpur2X7pkZw=;
        b=jwVAXX6ctoom/SakTujcHFy3d4+dzYJLUEWTOhYi4IBN/iiqP3wBQJKnGyAvzB0YFB
         +monmLRmfBrt9+PdH5roIlx2GGEOxJ3vg5E6KZVgKPuHz7GG1G1/aOihf2YtW+ydsskR
         1y/wdO9ZYIhzK8WFgXq1z2yGnzyyVEPztyimGE7bvox8Kvpe9BM5FhYEqdk4WLR9TkfB
         KUYfvqQeo6QQq8xffnkPVuUfA2d1AAUcjWHNqXVcokowvB3sp1AmchvhjPuxBFgqSeow
         vmGvzkWzoq9c3xEyYzWFMyWcE1jzo0tgwz/LNQJesY0rMTL9gklUykmOzSG+PxUh8OQC
         T8bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164278; x=1797769078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WWxDaSLBQOvpovSwqeu0bwQzEMX/rliIMpur2X7pkZw=;
        b=BSY79YdusWc2pX6oe5c+T2aUNP4eCZqBgmJ9gGsijEECDjpdebbB3BT6aK6tVvGDWt
         dMqlBT05JYJI+C5ZvmA87kGmy4gqNvcJlkyIn+jm8IavK96mGvCMaQio3XQpEfLL8fem
         gpTiq3Uy422gSz3KaWL2qZCoWmxN6i7vuMgh+tfBHCmSqK9hrmgWruAqCPv4voC+VEXn
         XeMUZHMQROku22XT6tLntxq+2ch6g2QN8ctRcElwbpNyQGerog9BbriRPS3KiC1fDcwq
         P32s+rLXAv8FjCAppejdfqthS2FzRpjXKS2YlerECE4CjMsv1Vtf6AFBADrmK6kKQpF+
         emWg==
X-Gm-Message-State: AB4q+uHRyHicoz1AcTtj/slvRunYxhMkLJpUdsLCmN8+mDkMmoJpWeo8
	Fo+KZwRjODVli96C6AVFgOSVP2Dyoq9F61PRC68GyqRcC14TfQlllWp+
X-Gm-Gg: AZFdTZfHADSHQlGYOHVtZ7EC2CV7JaiPTzhVPHijCZPbapCLcdEP+OLZcLjbXqQYSEm
	dTzDj4cBq/7zehmdMZv07Sy/QdAVtTpj0ftvWke/1H+Wlwc+nRHubVSB4Ng11xRc7a8OAY/q352
	CNdjos2iufSolWQsAuJ0DuNRPth3v+dwb9tZ5hm1AfenNM89c1l/ZEmuItQagLvgDwdzyY+D+rO
	6EFvwoVMhHor2v69B59u4GtPlD3kmPPvjTtFdZZG/2mMFq7HyrEYamPT3Ychi5iH+QyL83x32GM
	ect82fDzWefbc69LyN3P1MstR0nDvwzP8ql3+1GNLB0eNs4q9YFzTSx5Ow+z68KnRQhtDpkXa0J
	4oqx4BEL4YeeuMwf6StejELThr0kcCIkAtXmoKRKWfu+Aq/iPWySz8Cma6IUJawbELmUpFHoGN5
	k/fTCl8fVQrAkpuuvBgcTpnYm/qbusQyLotGk1lIHZLzfvqLJw+qmFg8a/MLgC1vr3aXR6QAmQ0
	hcJqDtjVLfNHX/pZJ7z/eZ4lwe2ssCafsT9AfWtkuTqK1158qRNw1GCPku3dwKg707FRUOD09Z+
	7Si2+pSyDShKOT2U7fvG845l5W0xr6u+gL4y5YClwIU=
X-Received: by 2002:a05:7301:1699:b0:385:5b47:8aad with SMTP id 5a478bee46e88-389f63cfcdemr3931087eec.19.1797164278024;
        Sun, 13 Dec 2026 04:17:58 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm19914945eec.25.2026.12.13.04.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:17:57 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	dan.scally@ideasonboard.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2 0/3] usb: gadget: uvc: look up linked string ids at bind time
Date: Sun, 13 Dec 2026 12:17:20 +0000
Message-ID: <20261213121723.416792-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The UVC function and its extension units can be linked to strings in
strings/<langid>/ to replace the default string descriptors. The links
store the id the string has at link time, but configfs renumbers the
strings of a language when one is removed, so at bind time the stored
id can refer to another string, or past the end of cdev->usb_strings.

Patch 1 makes configfs change the strings of a language under gi->lock,
so that their ids cannot change while a bind is in progress. Patches 2
and 3 store pointers to the linked strings instead of their ids and
read the ids at bind time. Patch 2 fixes the extension units, patch 3
the IAD and streaming interface strings; they were added by different
commits.

Changes in v2:
- New patch 1: take gi->lock in gadget_language_string_make() and
  gadget_language_string_drop(). sashiko pointed out on v1 1/2 that a
  string created or removed during a bind could still change the ids
  that uvc_function_bind() reads (sashiko). Tested with a delay added
  after the strings snapshot in configfs_composite_bind(), while
  strings were created and linked to an extension unit: KASAN reports a
  slab-out-of-bounds read in uvc_function_bind() without the patch and
  nothing with it; lockdep is quiet.
- Patch 2: set xu->string under opts->lock in
  uvcg_extension_allow_link(), as drop_link already does (sashiko).
- Patch 3: read opts->iad_string, vs0_string and vs1_string under
  opts->lock in uvc_function_bind(), so that a concurrent unlink cannot
  clear a pointer between its check and its use (sashiko).

v1: https://lore.kernel.org/r/20261213105353.239790-1-vineet789thakran@gmail.com

Vineet Thakran (3):
  usb: gadget: configfs: change the strings of a language under gi->lock
  usb: gadget: uvc: look up the string id of an extension unit at bind
    time
  usb: gadget: uvc: look up the string ids of the function at bind time

 drivers/usb/gadget/configfs.c              | 20 +++++++++++++++++
 drivers/usb/gadget/function/f_uvc.c        | 25 +++++++++++++---------
 drivers/usb/gadget/function/u_uvc.h        | 10 ++++-----
 drivers/usb/gadget/function/uvc_configfs.c | 22 ++++++++++++-------
 drivers/usb/gadget/function/uvc_configfs.h |  2 +-
 5 files changed, 55 insertions(+), 24 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

