Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525110;
	b=Ip2TbIkRZlSRB8FieHZ1prCwIo++LJmxb0WqjZUtt7gKpZQKlW99zVlnHaN2r+uZBx/P
	 k33twiEht5mzP4+9GnWBmvFB2Pk+jubl2FM9prz53nVuby2QDT/ASuVLvcvhJUi6eslEr
	 In7YSJrLhQxlekfGWpjOJhxYII2DlrQkOPpKsCua/fGr9++nLWHdoyFG872ovyLFh58kx
	 R2UyvQNnA/Om2Sb8WS/5fmHC2SLvMNNCbK/hDNzmyl0BPqSyD/wHHiVj9Rslc294r52Tz
	 DJtQ9DiyPsHJhgK9JAZ/mxljJE/SWPlJl95/ubBEfTfWyQ9KZJzL66DnPfoD4flUwKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=718XuSCfqAYL1wnTQa7lkhkuJptQxVyC9ASF1pgd45E=;
	b=Y/9wVOitPwi0mRhk2Bd25dfsHq7wyBTmJ/70fMLTb0wewlnyPbhuTsSVys5vqnbBzDie
	 mQWUxDcKQcJgypAAk4cOtBwVjzOcA4tx/zNExosYLxwUI7u+CdjCXpv56yyAPL443U06k
	 E5se5ng6HQidOlmHZMVIG/vj23PQ1rZ4YB+4fAIQj8SJgTSZtG6CF8j0eFhrMQMjreb8u
	 O0gGnbd17gdcZo368C6OTvaTmSrln8SYmLjGgoRKXXpi47aBHLF8gMuG536FbKLAy+7b0
	 I0I5sEvkg40DRcqRR8QkLk3sgGKr0u3FYftTEkTZc9rDX5GhTbEKCHipI2L9XRh8DFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0KxIFMV;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C83606A32F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C83606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0KxIFMV
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3766493c88.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525109; x=1797129909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=718XuSCfqAYL1wnTQa7lkhkuJptQxVyC9ASF1pgd45E=;
        b=K0KxIFMVC14xS6cmMcnwnVcdn7BCXbdaVxO3q/I8x3bcjzFIqPNowBftwPbD56uj9f
         VbAGdWx9VCPK2H+nklMFnaiNamOh6RJ/gtMojFyqyRGmKfGk9rX7NN4soZZNazvq0mdd
         VoFFY8AO78/ITDuDrnG6UH7+WbXaCp2k7fjgPznKwvtT8coUCuhXH+k0ysT/jkPk7a04
         tI4OLveXwwtJOP6YSZhmgHfNfDR0X7XNVYMxjIAAbZuMcCdBtH6Po39EbFydJ4SF01Rg
         GdABw0ZvzL0D4YJjrhUzqc5QiN6zr8/5YadqV4ktThM9F5lS27jFGiGzyrlDpmTcJP7k
         B/3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525109; x=1797129909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=718XuSCfqAYL1wnTQa7lkhkuJptQxVyC9ASF1pgd45E=;
        b=yEvP2wcFC2QtxdNM66KAQwwMyOCaRrpe8EWiMGZu+ADnS+KlPPPCsw2q88dWxkMJsz
         6CpS7N7+f4oSwg1e62NKqL6asAcBLZGMci8V0Ahb1mr7FRarmHHut578f0ui74y04TKc
         LHU2GeTzUDTjBGsugi4OqeFCIaZmYRpozjblX2M+ln8KuShvuz1ovAYUiSY7Sr/XuShv
         PGPIGFgwTNIdU6fnAeWMf8YYLf+3rdmgJqEAU2CamXUMdeue2L+h3lkJkkOupIENsHI5
         xM5N2r9JpZmELwOI3ZxcSKYl19WfXPL6gnJqT5rOo4TUCHLlojx9G9DGrw/2BRnST+C/
         tE6Q==
X-Gm-Message-State: AB4q+uFxQYdidzzlOTBa25cE5CDnyrop+lYlCHhU4N5xSkBeStL+wmQ3
	k6N4llayeXlZ7aqw0R6uRPdyociwBf64gzWAHzTdYGTxKTxpDBguku/gKRlqCQ==
X-Gm-Gg: AZFdTZfwBzhk7limj3bTNTjXiC8fOjyInq6GX+A/ddMY0MkcFKXK+efxd6IYAvxQhwN
	RZCTi+M0f8P+O8c3KwnuQ7hCD89HGQ1o7uBduCCMdKxjLGOkkkaVjFJ8ZxFlhJ1LnDryLdj8WhZ
	Z7ga28bc3ZlXkh3P5+BQqeP+ZOaBLqMLrQolvF6EusIR78Tb/pO7NVhhYX2luZMWTDc8JKwYKJD
	HPJmrw5FAomxr9vEnHCeFHQHb5/h1sSb5NvSHPqMNKYnMk0g/qVBqJuT6RbbTU1WtEKeXDZ8aeK
	441TbP95XxZ+47b9IN+PC09w6RnwGX1FZYpDgkiwoo1zGaHgmjxSOoU0xumenqkpPee3Qv+22s6
	pEHmI2qlbLRaufQHbTv8WSV6jr0MC+4f/eWyT50Qk/j1jtStCTOyOGptQuGBQ1C5lLLl3mbzxQ7
	p+26ul/H90vvfJaOhCsdFL0XdaBSl5xmVGIzA2plIqDuwPBAYTCRmvNRbJufAa9mFVq6vG3Kakz
	PzzXnaVHztz2a5KHljW5Dl8QVA1H9QBd4WC9DqrGWpzK4of8QD1Uln9tfJMSYC3MmSVgjVyKGSW
	gakhK5alpCIb1A/1MklO3hgZhJXJNeBHXDfY/P3qTADmuYdI1iQ2cjxgvSYYF9Ou4vIwzS/4yoB
	EhPBH5pjRwNhEP+OSsJqvZWrX6wZ81djGCcQ+MIGrsC1Fs7ogIpbbK5lsg4Mkz169rHLRmm7AEV
	tXmrRpdxcw8gf1LzyZl7XYxPY=
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr6873161eec.41.1796525109326;
        Sat, 05 Dec 2026 18:45:09 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:08 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 02/12] usb: apple-mfi-fastcharge: Use pm_runtime_resume_and_get()
Date: Sat,  5 Dec 2026 18:44:46 -0800
Message-ID: <f18e16556ca8f533f4455443b5e9e24089095bc6.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

Replace pm_runtime_get_sync() with pm_runtime_resume_and_get(), which
handles the pm_runtime_put_noidle() on error internally.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 133dde848dd1..81138e9df9ad 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -119,11 +119,9 @@ static int apple_mfi_fc_set_property(struct power_supply *psy,
 
 	dev_dbg(&mfi->udev->dev, "prop: %d\n", psp);
 
-	ret = pm_runtime_get_sync(&mfi->udev->dev);
-	if (ret < 0) {
-		pm_runtime_put_noidle(&mfi->udev->dev);
+	ret = pm_runtime_resume_and_get(&mfi->udev->dev);
+	if (ret)
 		return ret;
-	}
 
 	switch (psp) {
 	case POWER_SUPPLY_PROP_CHARGE_TYPE:
-- 
2.56.1

