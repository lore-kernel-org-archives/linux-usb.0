Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796703154;
	b=0jyvANSkOtiSB/bMTpEecxuZFyHuynhzoowX7zB7/OydqHt1NnExwX4jXUc+XZapDP5+
	 atf7AFVDzRlAUqZAsyxh1OK85thIG7hwDrDSNGq71/UpmAKEvcHni2snSpC7hTo7Rumax
	 81a3TgXzZCVRkE+UpJz/q2sZbtuOUc17vqObrtH8og+nzWPfOibH8xy0OYnD2TzqR8+mM
	 8z1/UAEI8bXfVV42qvsooVt+0kBNZ6CUCefPdZ+1lNoi+z4KwlHiW/0+QIOwaGT13lxpD
	 YnmXvPsOLPE2ChYx1z93Ckf6nM17TCMAOEDtNMpmUH58FeMHH0jKZPH2HlvPPUrY0Og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
	b=qVlaZVT+MAxhinvpo19bEQlQXOO0Fbb/OdL0SOe3yKIoXjLrGW2I8IoszP0uT/FI0f17
	 mCCQHJN0xUmSURODXXlHwHV5J/Aid7FG3Elf1z5ltMURq/c1OO1nGoHYvdTyA2kq3Yh24
	 k7GY7b7SnmMSsKVHdzSvFjeXCG1dis/HE92E43mvuf/xIlWg6/UM54vI767sPJ9QYFFr2
	 +Np4g2IS6pWKXXM0s5U7KW+4zX3fJ98wMkBlXn7xGaQvp9MSueKqP4sgtvZj2OTBmo2uk
	 wTdp0CZ2jT8EC/WnBHV00oJk4meu08fxPELk4ffGEYe2V8YOSxClOd1hdtytEPxpvGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeECCHty;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52765606A330
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 04:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52765606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeECCHty
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38747f42472so6514507eec.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 20:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703153; cv=none;
        d=google.com; s=arc-20260327;
        b=KExRr+XGLsoi+zjdtJeIK4dP5hu/sbcJiIEQr+w/2UwNc6JbeMtgPj31eNDgVeihP/
         ctuV7chxPupuZ2cmDPHEVyBKYtO/sCEjOpVwo6sqlfosGnrDSlryK2vnebJohfElnth5
         docldVL2ICejsLjFtoeqq3x3pNXAWp1CIaqYFYFNoQrkHqTg/gTBIqaIn8g5NsZ1IFfq
         zAo5cIX2rMpQFdLO/D8Jgz36SZ2t2ZtFJtwWtpP/JqyHt1BxrjKrJ6bL1tJUqTDQXRhy
         tdi/miTYWHh1gLQwjRUMOgEhLmYscwoS/zX/sHo5mvYj6OgyThxgLoqiOv8QWPI/cpJx
         87VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        fh=eVbtx1zpqTChOGCLW7xy5lwCTLWSzYDwTOxpJTqLbag=;
        b=aEOaTR7zSCmge9StvV+Rs7s/FUkaoOzKvLtF+cCBy3VnfdpkTkAD8Trsm6OhrS/Rfm
         pHsYU9EN6K94OaN4KNaSpVJWzn4pNd1163Z5lV+Z+XSnQnB1YJ+UQTPnS1hDxnXRxcnG
         PSrjOB+OYPgTyL1QRSSVKvFzuddLsy+lLH0qN3VvKY+JbzQh4YkaSR9C3wBtXn2OXciV
         66gQRA1/K8HOApKNCgJpaH+v98caJMr/aygs24HhLgN5gAb61v2/nH8v6YG4/uvvdkGO
         i04Oh929x325jd7OxseSzVcW0cenAl7ae4qK72bqkhnjLXT/10xOwXLrJLiiIhB62gfw
         q6RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703153; x=1797307953; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        b=eeECCHtyYZnDYvRPWmemciWenHXAt+MciAldOcMU9soZfn/7HY6UMfCPIrl0eLVQLc
         ufSqvCTDdzLGRPaLqy2eTBMxsIDR25KIlYxt/LJCv/CoevcTZG7ll1zhHk6pDsNRA3U+
         FiF0/69W83eDTbUW38FPBy8h62KxxgxjdIS/7+EVQrmIxhCk+5LIxrOS7MUzq6KMGNOt
         PD1UYv/1xLPZ7rk9tj7s0pcr1TX5YjsTEfbJ8FZ4LoAFExNJa9B676LtOfUe7vKnxoRq
         SDMUOHKq90hE0ZOSzY4hLlK9prA5equ2FB2pLdh/KbagNcEMq+FUFEVPR6JB9CVZCPWB
         toBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703153; x=1797307953;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        b=H1IWtKlTFU8WeoOwoKngMjxVjR7XQ+d6H2fzhpA0LSB4tCgfob/RTv3kz1oi+HD5fv
         XJQaQt+cccVSReCM86C1zelPZFxRIBf9Y6ASqR4SEc+ZiR4IeY9RyNkhj66X4VT197aw
         5OyV336AdhSgmSUKp5fR0MBXYDetb0A2BqKmKtxRk1uKskIhOdWjNeNDQxzXg5JyrbYD
         RmjaKW/eJ2Bd41RZ5/UevxFhhi+X7+wexiZ7zLM1Z+6s6ybU5d2Yiuz7VcI8Cng88XXF
         8uqpko7kvlUK7UaeQDW6BU1KM/nSogMHPYqfs+dC1oG6ZmuwQFEjpmCLG3m24CTZpOgu
         SxEg==
X-Forwarded-Encrypted: i=1; AL+hErFvy+4hJMik3Z4UCw0wYy/q3yKrS1v1vmodnbF9l/JA8CZHG7Eykv7L3UJ06rPizHjZbHybZx23+pE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDH6k8cfiMQNoYWmJTfM+mHmu5/dBnImQCfABPukiMomtJbrCx
	43WY4hMCjd8Txl/HMk4dNZy/SOGfHBirx4UNnaYiuY58SItPLUnpdQgPy+nESbvkUKGlkNyN7Ks
	wWVZcUqy3Pd1apRUUbzPsB3faYKGoTzI=
X-Gm-Gg: AZFdTZfFetpZI1KdoXSn0F7pUTaGF96PUWZ7BKEFXwASV+zMnio2Xm3oO61VZqi2LbS
	NGxY82+IFYabo2R9l37FIsH3PxonZ5GS3KV/iPCWC7mOUqwd38tqpkVsta8dRvKn4H6DqNCKjvZ
	VOiFF1k6WbpENL3bBQ/efZ0TQzRzJyoHs1GKXTYEYdGB5lzUvKh5l78+Rhxkb3T6ADREqgfHm3S
	5egs4nmFCDLwy/gOH1YTHXCxeX9wvl1tYCayv0LHyIF5ZC2w7WHfROYZ0indtdBsZlYDYBFDC+T
	kl/K5zREBizergP+upQb/aUz18XxARlsDeADB91bEEz75HrAvLOxcSacVoUMnIS9jxuv3YfkTCn
	UOlDIKO2j4BtHcKxB+gfnQpY6ns7fjF1ryoKbtSYFIjShvERh8a6NsIoaKcMEOXP9hloYGg==
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-38752139e71mr10865524eec.6.1796703153308; Mon, 07 Dec 2026
 20:12:33 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: R H <rhaag71@gmail.com>
Date: Mon, 7 Dec 2026 23:12:21 -0500
X-Gm-Features: Aa3M54o80eAOwf3QDzi2wGTnRcH6UPCuhnmzb_deh_Qcf8TE51yIZoj8FOu-VXY
Message-ID: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: christian.poetzsch@kernkonzept.com
Cc: rafael@kernel.org, linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I can confirm similar symptoms on a Lenovo ThinkPad T470p running LMDE
(Debian 13 base).

Hardware:

Model: ThinkPad T470p (20J7S0LY00)
BIOS: R0FET61W (1.41)
BIOS date: 2023-10-10
USB controller: Intel 100 Series/C230 Series USB 3.0 xHCI
PCI address: 00:14.0
PCI ID: 8086:a12f (rev 31)
Subsystem: 17aa:505d
Driver: xhci_hcd
Kernel module: xhci_pci

Kernel versions:

Working: 6.12.118+deb13-amd64 (6.12.118-1)
Affected: 6.12.121+deb13-amd64 (6.12.121-1)

Observed behavior on 6.12.121:

External USB devices fail to enumerate.
Connected USB drives show no indication of receiving power.
No kernel messages are generated when inserting USB devices, as
observed with dmesg -w.
Both USB 2.0 and USB 3.0 root hubs remain visible in lsusb.
Internal USB devices remain visible:

Validity fingerprint reader (138a:0097)
Intel Bluetooth interface (8087:0a2b)
Integrated camera (04f2:b5c0)

Rebooting into 6.12.118 restores normal external USB functionality.

Both kernels are distribution-provided Debian builds.

I have not independently bisected the regression, examined the ACPI
power resource state, or established whether connecting external power
triggers the failure on this model. However, the symptoms appear
consistent with the reported regression.

I am available to collect additional diagnostics and test proposed
fixes on the T470p if that would be helpful.

Thank you for your work.

Rob
DIM8 Labs
