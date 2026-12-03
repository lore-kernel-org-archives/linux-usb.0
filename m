Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309011;
	b=erZWJIePA66by+tmd22ZcMq3juYjhd1rPBg9Bk1ZjTt3fkvurY+RGiWnbVRGEzr9XTxw
	 Cf41QQfkylVLc/Ww2BR0ykMniBe1qvnr/cn/efoMwa+Mn6p7Q2bIYap2KUcmu2xF6nf73
	 bckXu/60TsIVRzxTpJiot2KMCAbNg99nKicoCmg8WbZcFZQvrjk2ekbdq/xzumD0VSeLc
	 Jd5PCjtgP5BQ4VCwCvIQenx87zQ5UMn3T+FQ1NfZikFOMr9Dr//615fvbt9lRHagJyXyN
	 kkKFUozk/81uK9svIm2ZaGA651E2vHpWHukQ82UQPJUqMD9ZfLoTetY+utFL5K/im/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309011;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6hjr3c53QZS1aYYgJy/j02tzilOoA7jaXNYFaOc6BFw=;
	b=dl10yGIoTNUpZc1hT3oZ0qrpxDojYwrycm8d1gmDNYeY8hx65t5X4u90wiQZbI68vdCj
	 C0shi8sviU2EENPlaqF9iVMsAvWZ6ay/8MbcYKtAxwUWb/65szuEB33iHz0fiQhR/8F10
	 cVWLlmrXzf/p4Y5ZsD2P/MWW0TQpCRI82lKZNcHOuYZWpii8KkrzSyI8ndFh14xtKlJoO
	 1RJfJ6+MyDBK7zm9nuvRGd7kb7LGorfyJQkGGxReU2pr/Moz+wJSjI+/O3Oi89i6sPmCf
	 RUXgBIs5Wl6r8NKvoVa/guCtJSVUwvlRiqeN6kDZEDmfxJyoy/yaP+mMmctU1S7rDPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FiJynuLv;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D676606A683
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 14:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D676606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FiJynuLv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796309011; x=1827845011;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6hjr3c53QZS1aYYgJy/j02tzilOoA7jaXNYFaOc6BFw=;
  b=FiJynuLv1SS6dHYFyJmNXMJX4si+3ZYOZT+GjHwdjsmCaR2lxrsihtaV
   eJoIANP7tY0EFVYocXpN5Ineoav3nO6He+i4ro99j1vG3vgcbQ+2TAiE5
   WvymMIuX6yn2rHmue+baJMx/cdoct3oCWwCQrZiUxxRKES4riby9pKrfI
   rInq6UGoAZW/cK5CbT280UK/I0SUt8c9Lpr2nKml9PhKOgpTyQVicCCtO
   Q7F5VCaBd7kzxtFDuArlxtp9aYTqN5POdXuMpa9JcZymbnuaAOTJTgYh9
   9aiwtKjwnWWX5LgToqFme1S6JaOIyCeuPG4G0mnFaM05AweKMvtZrJ/LM
   Q==;
X-CSE-ConnectionGUID: bWRlC0xDR3e9eIeCLfGShw==
X-CSE-MsgGUID: uH6jWZKyQg+5VG0pA14r4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5182629"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5182629"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:43:31 -0800
X-CSE-ConnectionGUID: LFX9DSruRr2aYtJeh+mrGA==
X-CSE-MsgGUID: 5ajrhCzmSDuaxYqZMn0o9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14024145"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa001.jf.intel.com with ESMTP; 03 Dec 2026 06:43:30 -0800
Received: by black.igk.intel.com (Postfix, from userid 1058)
	id F2D9F9E; Thu, 03 Dec 2026 15:43:28 +0100 (CET)
From: Niklas Neronin <niklas.neronin@linux.intel.com>
To: mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	Niklas Neronin <niklas.neronin@linux.intel.com>
Subject: [PATCH v3 09/12] usb: xhci: document USB3 PORTHLPMC register layout
Date: Thu,  3 Dec 2026 15:42:41 +0100
Message-ID: <20261203144244.1680587-10-niklas.neronin@linux.intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
References: <20261203144244.1680587-1-niklas.neronin@linux.intel.com>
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

Add comments describing the USB3 Port Hardware LPM Control
(PORTHLPMC) register fields as defined by the xHCI specification.

Signed-off-by: Niklas Neronin <niklas.neronin@linux.intel.com>
---
 drivers/usb/host/xhci-port.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/host/xhci-port.h b/drivers/usb/host/xhci-port.h
index 63efb0170c3e..664aa19f00b3 100644
--- a/drivers/usb/host/xhci-port.h
+++ b/drivers/usb/host/xhci-port.h
@@ -169,6 +169,10 @@
 #define PORT_TDR_MASK           GENMASK(7, 4)
 /* bits 31:8 - RsvdP */
 
+/* USB3 Port Hardware LPM Control Register (PORTHLPMC) 5.4.11.1 */
+/* bits 15:0 - Link Soft Error Count, if LSECC=1 else RsvdP */
+/* bits 31:16 - RsvdP */
+
 /* USB2 Protocol PORTHLPMC */
 #define PORT_HIRDM(p)((p) & 3)
 #define PORT_L1_TIMEOUT(p)(((p) & 0xff) << 2)
-- 
2.50.1

