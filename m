Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525114;
	b=5q2Z274/gr1g3ugcQQ6s0VE2TvkCGVaeFhKVnxrxSdyrbDp4LciqdZ4AX6v9ziuqpcko
	 U79QiSs7Be7xF7dHANxM013j57ofIYgaNKjJVQAPvie00hopvzG4ZPixz69HBuO0DMFfG
	 PvdBMIKcO27IDjC52cS50lL1brDAKe3Sgc5OKKZ/VaJQIJInzCZkIEsSoqaq/DNOEU7N/
	 6M0vU/XgFE2xdR+tNd1UMHUCganq4ohH8xsB9rwn66iFwOpBVfnWgNxiw/Vux+Tr9uNXS
	 U6OgKdzhQY1xOIQdOTJhl0TutGJpgGamKa6ayz9MMzG/so3WHjfEhgB2/WRhnuRDtuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3CRo6U0IW2z2tGwa8rzq+AW2sgsxL7lf6ryGWDRwQUE=;
	b=GT2kDRIzqvPLx2lyogrxwznWWU9Fi+bxGxEXZ07VZGReHK7knItg55ieWLWbyJfpfB1l
	 pAjg+hTxlS+r0zNah/+dGqxJ6q2NMx+GuFYXi38OMePiloYtLKtOyy0URFYg4FUI54fkP
	 uQZGaYGr6gCrSoroot7udN0YsPVQ9BwJ0Bqw/4jOvF+pA5KCdA0Sx22dP893FvUzY6ZQZ
	 h91onDfV/GG6fqwobam3DRuOIJTNAUqqlzZE2+eOoxtVSe2rm2McvMyGGiGkr6KTaJ+iB
	 UKDEsUcvobNGaqFM5+mVLQRuT/LZstTWwDolzspnnfsaVinVnmQXw2hZID4bfhoZb9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuoFD07r;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739AE60A260E
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 739AE60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuoFD07r
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso3628327eec.0
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525114; x=1797129914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3CRo6U0IW2z2tGwa8rzq+AW2sgsxL7lf6ryGWDRwQUE=;
        b=HuoFD07rcBMYZd4rouKuH9VWshyRC/ZV+J/4IZyvQ6HQZfKM8+qcJI5SOkP3Gb45mU
         eVNC+hBdPX5jpH6NFXCJvQU5Jp3c9ywrrI0e+XtvuIZ//wjwZZfFHwYhO5ZjN8e9UaaK
         9vY1m6P2Wb7kFAuyiWL/PR6gv2UhxleiKuBR4+nk/m7V9Imxc5EEPSinbE8wwa5YmC/b
         hWBF6wzSrIiUKqY8o6V2rI6Gr0H+QygfpdGxiNeTexfAq4NTMFv0FLVZK4eRGooriZkx
         GcB3OLaV5oqUqR6zYxwrpQ5gTJDlLKuCtHBfZo6T0n7b80KrX9538ZxBoC6Ie8YgbgFk
         5eVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525114; x=1797129914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CRo6U0IW2z2tGwa8rzq+AW2sgsxL7lf6ryGWDRwQUE=;
        b=SbUpHfsRaZnS+yvmxfxSdWFrUtctdlS5EuiCahdGie9pSW3RIbeeWxWNnOiOcsdq96
         w2HOKPumVrjq37QTAW7HhECGz9brNO/IIhuM5VQ64hG2SQbRxwAIXZ2t9OQSMA+ghFax
         iAGfLdwX8PhcR0V/ktd/32FdjpC9SNi8UPZ2/YWFUHnIqBH4Z9GcnuowZofMcY01rkJQ
         xvj5b0QsDiTpWWb+VEnSgnm5s5R86aO0e7+TGjPi+1s9w0j8RvoOy86Vs6sIPR4bNfE4
         UMYfjYNxOm6twMzSKhN2ojdVfhQSaOA2BmldFk4aFRzMFu3L7NHN8BMC36/8Gp7h+MzG
         98og==
X-Gm-Message-State: AB4q+uELqD8QaCAapYJUMJiNBQxpzIuEmpgRNCHY0PHfDr87EccW3GQZ
	ETMCa4OI8zq+ig89SFlfyPAB6H53h+wOXo5YLPyFDiN4USW+P/6i59i/
X-Gm-Gg: AZFdTZedbB3Mi8bdGz8sjtVVB4d18LW8oV2AD+oqaZwj6/OXbOHX/cbv3Wlnw2ZtRse
	pFHejLTn0LkrZcRGjqe45/CyRM6IME3HEfFSCTSPRHynmc/8vXHTNpJXjfvoZi0YVqJquVD0gPH
	79ugIYQYsluECtc+/fUHRCoB2Dj6vfne9jOFVdELDd9GyVlvQi651G6LIfv0uEYLyzvgCJfP3bZ
	Yx7YdXP7qlJeZeWZwV85/N5pzuUIxg0QnUBKD7ezbTriAVArSqKH0o0dzBE+Ntsl9AxM2IgN4TH
	Jyvxafd0shpje99oA9EDV1eNysM599AHINt0nrBk0IYlv3l5l7Jz8IXqKJ+lidIOFtazQ/lwttT
	OSenN4k/vvP1m6JnJxMHDFrU2XsY+ZU25/9VXDa+gK0M8coJ60OuHlz04HZWMRXd6azT5aT+Syk
	sO/Ad6rrtvl6bPc954yLbMbEDmpV7dj0gLRVx7pSuzOeABc8w0CPSkknt27SWnf6idsfYe4qk6n
	f7EB5rBKAa5Tme7FXyiM+BZiWF7irFX12jP351YxrJHS+iqMQLEZ2O0mcPiXBLSOHtBmaCgIrX+
	y8F2FWzITMEIaaRlNNv/30nJjVxLeXfBGiqxEuj8ndsJ1adas9D7yOdB/4jxv+5ugnkjQyhJgBA
	tqrFvk3naSortvRxTxsyU+6iiB2rQLQg6D9gMplCWQmKLfXefj0sUn8+4BDLktUFkUl0R0LKGLi
	7YLbDejM880U/GjqdzRLI8szU=
X-Received: by 2002:a05:7300:802:b0:386:b745:ac60 with SMTP id 5a478bee46e88-3875218d975mr7555786eec.18.1796525113618;
        Sat, 05 Dec 2026 18:45:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:13 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 05/12] usb: apple-mfi-fastcharge: Constify power_supply_property array
Date: Sat,  5 Dec 2026 18:44:49 -0800
Message-ID: <f9eeb5dd866fe29f8dc1e9d89f3e273afc8b8d1c.1796524906.git.rosenp@gmail.com>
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

The property list is never modified at runtime, so make it const so
that it can be placed in read-only memory.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 63ceec5c2c3f..24d6a11cb5e0 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -147,7 +147,7 @@ static int apple_mfi_fc_property_is_writeable(struct power_supply *psy,
 	}
 }
 
-static enum power_supply_property apple_mfi_fc_properties[] = {
+static const enum power_supply_property apple_mfi_fc_properties[] = {
 	POWER_SUPPLY_PROP_CHARGE_TYPE,
 	POWER_SUPPLY_PROP_SCOPE
 };
-- 
2.56.1

