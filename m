Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827187;
	b=m+HETc7o+WkpYuQ4gWwGGXwAhKOKq3kBGxF+pNEyuQ1x7H1B930InczqVyVOvlxvCcCm
	 F4IldJ5z+794RvBmcUMkoS2VjP/cAcFx3nmchvCBXUIroHmJDaHVWT/OzzE/eZ4wuMkai
	 0VGG3OLOs3/Iu2euFNLKPXc0pQf34dpN3L/2uLr7f/9yDrDZnxZC66HWwD7ySY8eTZs/8
	 dYUy3g3ehLyB/TyynZtnNViOYNc2H5wu4+7pLB1VCzIMi/McQTW1/5tuSR5HbhqKDG0PQ
	 xuq0qmtn4J0npY4Pes5/yhfc4j7C9BsQQRgewcdwraUkwlgXGSdu39piYokdNRhxyFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:MIME-Version:
	 X-Received:Received:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=rWcH0XYAG3UxGxSogfBTBQXjVyUuNywSjSVQphiVvJ0=;
	b=xbrnmixhBR2lvwi1qC8AxJJ8j2yHp3ibpocmsMmv7yoaaxXNok/yNzTKory/LOuzsnoJ
	 ZzsI6/YW8hXaiCz72Sqy9W/FnCICDYPJdWaRstxlR0p7jQDtBM9kkvLxH6PcwqqISjS+M
	 2uiqEkpTm/mgRZmK3ZYNPNzgvLDvc6zwLTA9Fa4FHs/RwPk/I5rZCHHsHBLKoYKetCBg2
	 Q0nX5Q0BkJ8kosJAWAn98n5pSXE6sFRGPcIyOZcx0lac0Ti0nOQQ4p715w5Sk2BKqycNA
	 q/p6bWmOwNlYJAo9cK9y8zTYy6OEYFbNg9CiYMq52P6DAjfQX7je4wbX1rxBJKoIw1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9YMawe9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3755C606A686
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 18:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3755C606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9YMawe9
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-68226988f6cso5891466d50.2
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 10:13:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798827184; cv=none;
        d=google.com; s=arc-20260327;
        b=BnSJEvYvGWxNtotXFGcX0h2aSPaHzFxp/XItorXD8D0uU6QOt/xDqPK5COC/qRuB4B
         QreMmr+eG5Wf2itluhctKjkr5d1a77db4o0fs7a1E4RRRgqwjmQMSUlTZL6Hh8yygUrx
         zrhV6BuPVmv2mXWBFunfeYG7XMdimH0CS448wa60NxX5bsXgbd7syNfPjqsfUpmQ4vTj
         DVC6ZQJNDXgY99me+Jnc0+5hJ1VgFAUUFVz+XGJipLWy/ygAZROsfHzy37MIPLBbwLmY
         lp60L8KtYJTT7YOpq/9STIvWN8EubGJFKLAurfAyzMNtwB/aH+8HV8X2faeJrlybEsIe
         /x2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rWcH0XYAG3UxGxSogfBTBQXjVyUuNywSjSVQphiVvJ0=;
        fh=18/qxpIzpRb+WYVwSY5u7zUesr2nKnXVoYvLUHrWUEE=;
        b=isjLXUiDM4vO0qkExnI8VcfE2rTlHPW3aWDELkP1zCaLO6ghr4nxGC+G8Lw0T1X+hO
         pfhwCyoHGPE8KtwJSjTE/xUD+OWdyGSurEjsc2rrsUnocwA4hIueQcIGUt0vFABn3M7E
         nHW3Zair+j+dqn2wF8NwXOYBbVWtr/ufb6W1pvHmiYJF7gQhFzxo3leW0T+mcmUailuN
         RzFT9tsciXmpoLkGQQLd+99CBWm+gY9khmaq9PxkTv41MmiAXOrr2FKBoAq1dFAPwHW1
         z4EvDP66A8pctLmn5jI49rDLuKbtY+l8Yjm3tuoNHP7QzcShBMSloWN0nA+A5/NJ4qkV
         jmOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827184; x=1799431984; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rWcH0XYAG3UxGxSogfBTBQXjVyUuNywSjSVQphiVvJ0=;
        b=g9YMawe9KW5fiUuOOPrtjiCvBMlv/3sT4E7Dbtr3TUrfKzXVTsCVRkrGzfjwVqR0HR
         1oPa+oB8B8lQ9tgY/EFBNp0IJx6lbsQwDp3quqThDq5K/6S0SkzFzJQGADeg06jgWxlU
         vMFfre8eNQjZ3XGyXimrIvCKBjZtM1jQKAOX0lXavdkpVQavT4VFVxQZjotBkKW3z2k/
         AusAhfMD8RRwksosLBWc2Y526Yi8drzrIM4Gr1mXDJg4gLIBTVhG/NWWPuqX7KiGW4Mj
         bKwczO/K8NSpiK13PcilecK6O6AyDJbGFxoGVXCtlqM9bUSZFs3OE2O8VagYHXfhZmQe
         J0nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827184; x=1799431984;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rWcH0XYAG3UxGxSogfBTBQXjVyUuNywSjSVQphiVvJ0=;
        b=b2YJDKiyiDNPyw5xxihWOhIObetKdAuEWhpf+0sjQGnTLDg5J84NPuQJu86VV62a1/
         +rTTiOHzdr1jLu/0na2dkN3+vP5hS4W9Y2eChIZjpLpBXT2TeeDANHNV01Az1Fned3KR
         FWev9UV5KC0bbceVBsQ/zcAWF4MoRcmfyrigTCLqFSYy35XYWSqoKqrrIEdou5UZHREc
         20pPpwxdeevvQXqMBKYi3nV5B5K9tulehCGaTmy/o2ShetaSug84Ex9LiZwA2kuuMjxw
         Tj8MKw+CPPRJgpX7nK50KpAaOO6wT3sYaVm/CpPnnAPG975NPH5HderqNgLrJqF6yDIm
         oQMw==
X-Forwarded-Encrypted: i=1; AL+hErGLxHNVg6lTcGKXswJ7mmUTvaFoe+ZK1Us/oRCDbOYa8/vJl29O33PpwiEFKo9V7AUkpzvdRCpc9Ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2BA7zqvPsfUfpeJCkYxIK12qHXyHLVjMiAz6/H/T/UeZ/FvYP
	blQG49T+L9oumP6IXoBUaU7Hx3mc4NMq4xg15Rii5tkafWR0SDGpnfskPsgQtqWM1kYl47pOW6I
	maUugnjiZFrifYG5y0WlX3BcCFPN0aotDhlErL7s=
X-Gm-Gg: AZFdTZda1L+MPos0TYBSj8UqcikLwB1Z9ZCE1piGCSINOlQNnGncEzNyHKykYbNsEba
	//xPl+eDXD+T1fO/eoI8pTtKFy+yw0tmFnNIcSZHVHgBCN07+ucSmEzFbrQELPgXMKkCuvJxPVB
	K10tNc25K7lg3Ps9nHwJFb8JxdiMwEantQxymE1O8coRhsZ7mLeqBgqTVkc0XXhGnfBMsfK9da2
	kdC2j5kcMrFk66/L5xDgDBEUu1M37B0IaP/As0sOfd1Jia6GafRYSifkf62gb+D2COtoMwXIEqx
	6+YQPex3vXIwzKN48dfW394G6G/hsxe3zNUkOjQorBwPNpkj6SHF3l/8MlA/Fs2US2rZ5SZ3/Gu
	s4DGBnD/US/rS7DyU6P/TKYT8crT5Yd//nSMtkkbBFaOUBYBDICkaZnT4eH/GEOhwO4yththjlH
	KDjXAkfg/Nz43hICFISTA9845cxYbKJYKtrzHk
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:690e:1c1c:b0:67d:bff8:c40b with SMTP id
 956f58d0204a3-6820eb58347mr8226370d50.64.1798827184175; Fri, 01 Jan 2027
 10:13:04 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 13:13:03 -0500
From: David Fisk <lord.xidious@gmail.com>
Date: Fri, 1 Jan 2027 13:13:03 -0500
X-Gm-Features: Aa3M54rqCUgKkTiJK-IAg3B4pPLknM41pzzkiN2jdsKwXIBBR1OQNM6s_5PVan4
Message-ID: <CAJiLh+1=WOQ5kfqyPi+v0UW8kJG2runLAevM9yDwZ5A=44JJ8A@mail.gmail.com>
Subject: [PATCH v2] usb: storage: ene_ub6250: bound the boot-block scan write
To: stern@rowland.harvard.edu
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org, 
	usb-storage@lists.one-eyed-alien.net
Content-Type: multipart/mixed; boundary="0000000000005384c20664061700"

--0000000000005384c20664061700
Content-Type: text/plain; charset="UTF-8"

ms_card_init() scans physical blocks 0-11 for one whose page matches a
Memory Stick boot-block signature. When it finds a match at index
btBlk1st (and optionally a second one at btBlk2nd), it hands that page
to ms_lib_process_bootblock(), which reads SysInfo->wBlockNumber from
that same page and uses it to size and allocate info->MS_Lib.Phy2LogMap
(a u16 array, one entry per physical block) via
ms_lib_alloc_logicalmap().

Control then returns to ms_card_init(), which writes directly into
Phy2LogMap[0 .. btBlk1st] (and Phy2LogMap[btBlk1st+1 .. btBlk2nd] if a
second boot block was found) with no check against the allocation
size.

btBlk1st/btBlk2nd (0-11, from the scan) and NumberOfPhyBlock (the size
of the Phy2LogMap allocation, from wBlockNumber) are both taken from
data the card supplies, and nothing ties them together. A malformed
Memory Stick can report a small wBlockNumber while still presenting a
page that matches the boot-block signature at a high scan index,
making this write go past the end of the heap allocation.

Fix by checking btBlk1st and btBlk2nd against NumberOfPhyBlock before
writing into Phy2LogMap, the same check ms_lib_set_logicalblockmark()
already applies to every other write path to this array.

Fixes: 33842cedfc33 ("Staging: Merge ENE UB6250 MS card codes from
keucr to drivers/usb/storage/ene_ub6250.c")
Signed-off-by: David Fisk <lord.xidious@gmail.com>
---
v1 -> v2: Shortened the block comment per Alan Stern's review.

 drivers/usb/storage/ene_ub6250.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/storage/ene_ub6250.c b/drivers/usb/storage/ene_ub6250.c
index 0da8b4b651fc..c7d23a08f5bc 100644
--- a/drivers/usb/storage/ene_ub6250.c
+++ b/drivers/usb/storage/ene_ub6250.c
@@ -2052,6 +2052,13 @@ static int ms_card_init(struct us_data *us)
 		goto exit;
 	}

+	/* Verify that the btBlk values are in range */
+	if (btBlk1st >= info->MS_Lib.NumberOfPhyBlock ||
+	    (btBlk2nd != MS_LB_NOT_USED && btBlk2nd >=
info->MS_Lib.NumberOfPhyBlock)) {
+		result = MS_STATUS_ERROR;
+		goto exit;
+	}
+
 	for (TmpBlock = 0; TmpBlock < btBlk1st; TmpBlock++)
 		info->MS_Lib.Phy2LogMap[TmpBlock] = MS_LB_INITIAL_ERROR;

--
2.43.0

--0000000000005384c20664061700
Content-Type: text/plain; charset="US-ASCII"; name="ene_ub6250_patch_v2.txt"
Content-Disposition: attachment; filename="ene_ub6250_patch_v2.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: f91e6963f10f5b48_0.1

bXNfY2FyZF9pbml0KCkgc2NhbnMgcGh5c2ljYWwgYmxvY2tzIDAtMTEgZm9yIG9uZSB3aG9zZSBw
YWdlIG1hdGNoZXMgYQpNZW1vcnkgU3RpY2sgYm9vdC1ibG9jayBzaWduYXR1cmUuIFdoZW4gaXQg
ZmluZHMgYSBtYXRjaCBhdCBpbmRleApidEJsazFzdCAoYW5kIG9wdGlvbmFsbHkgYSBzZWNvbmQg
b25lIGF0IGJ0QmxrMm5kKSwgaXQgaGFuZHMgdGhhdCBwYWdlCnRvIG1zX2xpYl9wcm9jZXNzX2Jv
b3RibG9jaygpLCB3aGljaCByZWFkcyBTeXNJbmZvLT53QmxvY2tOdW1iZXIgZnJvbQp0aGF0IHNh
bWUgcGFnZSBhbmQgdXNlcyBpdCB0byBzaXplIGFuZCBhbGxvY2F0ZSBpbmZvLT5NU19MaWIuUGh5
MkxvZ01hcAooYSB1MTYgYXJyYXksIG9uZSBlbnRyeSBwZXIgcGh5c2ljYWwgYmxvY2spIHZpYQpt
c19saWJfYWxsb2NfbG9naWNhbG1hcCgpLgoKQ29udHJvbCB0aGVuIHJldHVybnMgdG8gbXNfY2Fy
ZF9pbml0KCksIHdoaWNoIHdyaXRlcyBkaXJlY3RseSBpbnRvClBoeTJMb2dNYXBbMCAuLiBidEJs
azFzdF0gKGFuZCBQaHkyTG9nTWFwW2J0QmxrMXN0KzEgLi4gYnRCbGsybmRdIGlmIGEKc2Vjb25k
IGJvb3QgYmxvY2sgd2FzIGZvdW5kKSB3aXRoIG5vIGNoZWNrIGFnYWluc3QgdGhlIGFsbG9jYXRp
b24Kc2l6ZS4KCmJ0QmxrMXN0L2J0QmxrMm5kICgwLTExLCBmcm9tIHRoZSBzY2FuKSBhbmQgTnVt
YmVyT2ZQaHlCbG9jayAodGhlIHNpemUKb2YgdGhlIFBoeTJMb2dNYXAgYWxsb2NhdGlvbiwgZnJv
bSB3QmxvY2tOdW1iZXIpIGFyZSBib3RoIHRha2VuIGZyb20KZGF0YSB0aGUgY2FyZCBzdXBwbGll
cywgYW5kIG5vdGhpbmcgdGllcyB0aGVtIHRvZ2V0aGVyLiBBIG1hbGZvcm1lZApNZW1vcnkgU3Rp
Y2sgY2FuIHJlcG9ydCBhIHNtYWxsIHdCbG9ja051bWJlciB3aGlsZSBzdGlsbCBwcmVzZW50aW5n
IGEKcGFnZSB0aGF0IG1hdGNoZXMgdGhlIGJvb3QtYmxvY2sgc2lnbmF0dXJlIGF0IGEgaGlnaCBz
Y2FuIGluZGV4LAptYWtpbmcgdGhpcyB3cml0ZSBnbyBwYXN0IHRoZSBlbmQgb2YgdGhlIGhlYXAg
YWxsb2NhdGlvbi4KCkZpeCBieSBjaGVja2luZyBidEJsazFzdCBhbmQgYnRCbGsybmQgYWdhaW5z
dCBOdW1iZXJPZlBoeUJsb2NrIGJlZm9yZQp3cml0aW5nIGludG8gUGh5MkxvZ01hcCwgdGhlIHNh
bWUgY2hlY2sgbXNfbGliX3NldF9sb2dpY2FsYmxvY2ttYXJrKCkKYWxyZWFkeSBhcHBsaWVzIHRv
IGV2ZXJ5IG90aGVyIHdyaXRlIHBhdGggdG8gdGhpcyBhcnJheS4KCkZpeGVzOiAzMzg0MmNlZGZj
MzMgKCJTdGFnaW5nOiBNZXJnZSBFTkUgVUI2MjUwIE1TIGNhcmQgY29kZXMgZnJvbSBrZXVjciB0
byBkcml2ZXJzL3VzYi9zdG9yYWdlL2VuZV91YjYyNTAuYyIpClNpZ25lZC1vZmYtYnk6IERhdmlk
IEZpc2sgPGxvcmQueGlkaW91c0BnbWFpbC5jb20+Ci0tLQp2MSAtPiB2MjogU2hvcnRlbmVkIHRo
ZSBibG9jayBjb21tZW50IHBlciBBbGFuIFN0ZXJuJ3MgcmV2aWV3LgoKIGRyaXZlcnMvdXNiL3N0
b3JhZ2UvZW5lX3ViNjI1MC5jIHwgNyArKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgNyBpbnNlcnRp
b25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy91c2Ivc3RvcmFnZS9lbmVfdWI2MjUwLmMgYi9k
cml2ZXJzL3VzYi9zdG9yYWdlL2VuZV91YjYyNTAuYwppbmRleCAwZGE4YjRiNjUxZmMuLmM3ZDIz
YTA4ZjViYyAxMDA2NDQKLS0tIGEvZHJpdmVycy91c2Ivc3RvcmFnZS9lbmVfdWI2MjUwLmMKKysr
IGIvZHJpdmVycy91c2Ivc3RvcmFnZS9lbmVfdWI2MjUwLmMKQEAgLTIwNTIsNiArMjA1MiwxMyBA
QCBzdGF0aWMgaW50IG1zX2NhcmRfaW5pdChzdHJ1Y3QgdXNfZGF0YSAqdXMpCiAJCWdvdG8gZXhp
dDsKIAl9CiAKKwkvKiBWZXJpZnkgdGhhdCB0aGUgYnRCbGsgdmFsdWVzIGFyZSBpbiByYW5nZSAq
LworCWlmIChidEJsazFzdCA+PSBpbmZvLT5NU19MaWIuTnVtYmVyT2ZQaHlCbG9jayB8fAorCSAg
ICAoYnRCbGsybmQgIT0gTVNfTEJfTk9UX1VTRUQgJiYgYnRCbGsybmQgPj0gaW5mby0+TVNfTGli
Lk51bWJlck9mUGh5QmxvY2spKSB7CisJCXJlc3VsdCA9IE1TX1NUQVRVU19FUlJPUjsKKwkJZ290
byBleGl0OworCX0KKwogCWZvciAoVG1wQmxvY2sgPSAwOyBUbXBCbG9jayA8IGJ0QmxrMXN0OyBU
bXBCbG9jaysrKQogCQlpbmZvLT5NU19MaWIuUGh5MkxvZ01hcFtUbXBCbG9ja10gPSBNU19MQl9J
TklUSUFMX0VSUk9SOwogCi0tCjIuNDMuMA==
--0000000000005384c20664061700--
