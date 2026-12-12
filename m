Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081829;
	b=DeFOIaj0wYq1a2WOpgktImmC0n7z9iNYcYPfBZooNfr+qk8ZH9ePHaJDUDdw5R4lSWHQ
	 zy0KxT685g3WpWww0cg916rmacXHbG3nMNfERemyyTDtQv88vq+QMUlHSusFPML60UknP
	 eT9krBRp45mHVXnGUO1tZo5cBVRN6M4MZwQHk9owKytos+G7G6kHToJMCS9VnNnKPAXU3
	 Wy1goqf45iZZIDgk4OTIYMAwXNO9IhSEo7SCxHIelAYp4ttI21dX6IJ9hVYY4AXD5H/Kn
	 Uv2aARyvz7ZNCYTkuDImNFCgfifA8dVuheCRO44L/h1D/SeSUIzkRurN9ZAbwctG66A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
	b=DNR2gTEi8wFYq4dOZHiyY+4kIrqwypDA4y2y2rNZQLqSf6b+vdf3YN2eL+cpUNvaa2hg
	 Xy/vMunyQYfVXM58j5T9o4/CIKaVvwIJfdTEVrS55Mmohzk3CB1C1vUF/O7eVVD4ArkO8
	 NIWFAkhbxNKgSnHhWhIxwfNNrK0+HTs57ak1t5JGzmVKB3AXHJRDKhPRliEVORii0CeP3
	 /rF2AIcoFcl6Zdy5fljdefCjf5ecTLm6WnNQ8OwFUAptT6Tpko9cGA99KgnHmkehqpPHB
	 yrgf/0kE8fb3/03JroeHcgPGsUkwDNKGVYdJsZOqPhjlmXHd+d/a4uKY2jFS3kGLGVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqp5HTxk;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5C9606A327
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC5C9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aqp5HTxk
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde84cb8803so737391a12.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 05:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797081828; x=1797686628; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
        b=Aqp5HTxk8SWacp2GFpbuIq+rz53N+aS9I333Bmp1nQ7SHqxhMhwvjcqrE4LtJV+Da7
         pEt8y9hySv7QcxVYINRYSzCqU3GT6vNg3/h3ODj4p6UcMf76gS4p4tjx7Cng4DOnw/8R
         R1cUxKO61KCjfWtgsSsa8xEdqLhmbAMGdZ+TPV2Pf+UHgMmvFnE6a72Ryn9D0QnyFK0e
         2Ozy9WnZ37GFL6JwPoY1uB8JSBvyS4zbal0/GsKDVr+upNie5iFX7hatlbNZf+wTWUot
         KttdtJ0Bd252aEbR7jngatuKLVK+/kbjTJ0n4fexg6Hz4WfYKXARY06e1MDKzBO4HpXe
         IOiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797081828; x=1797686628;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDNxvl0K2GyhM89vjgqAqlx7KurvZGD5iE8MWYsZu2o=;
        b=KLV39FoYk0EBkrqWOJf39ZGKV7ZVpXFaGIEWZo+M32M8YQewGQgaR4ePiM4sOmSfXe
         kvLIpM1aOY+bO+h8Q0O1CqKRcqvB5COce3OHhzmYeprApV16aREvJjyqDitY/PpIclad
         +j1mj6x5Bg3/CTH3d5HMGgBZ7lkhW7slQ69c8SugdBpsG87ZnXQIg4JlrWvrc+ON9ohQ
         /ALIYhLijL+fchjQmgu2Ed6EinLbQNFRKjOiDIz6IXp0YQ3OLvWMas89quj3dFftOH/k
         rfUlav0Q+qA5XZn/zfnVDLaOKvaC1DUGjhu3zl+eT8iaJN0wuXZQ3MvmHdDxTTOGBNxH
         ampw==
X-Forwarded-Encrypted: i=1; AL+hErHDEUtYZgMa/ROQbSveK3HWO98JcAIXSx1GIhEhweP7UPvjcIIGURPIXT4RNb6+ecZsoq2LUhqQmAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnRdLwIG1mGkC+msy80prBDgjBsH/3//+0CC6S8uJh+op8o736
	2/MWFqqSr7xJfMG/z3wGJ+mh16bXMAgH7slKRJANY2wnpkobHTEaoIVW
X-Gm-Gg: AZFdTZcgAUvNK2AXbUgaXM2K9RfCwHnwSYYvcBJ3EAGxYV0A5TI0Ib+/kWrn4durDkf
	t7UB23KcsWIfGDMv1DUlRKiv/eXGyIOa9W+c2hJgE9s3pFPbwOF4CLo7s/8HS1DncsFQwRnZI5Y
	z0vuXLYPbNhmgZ8E8CMbIaLod5mMK0HwK8kFUCkDGo8jtjl3xNq1VJURuY1AH6EvA3/w6NMEmDe
	W5dxlzPCP3+UcTSP6Z+QdS5lN0FctYMIkME6c52p0uDEj9+18G2r2DMhBhfeTBZZHR4fOkfa6U9
	DSVxeQ289QULmWUYuzbEySbK68nKF1Bz46/ejERLZnxMVwz1kaiAV6Fo5WfP8dQh8lWCFlWkSjy
	OU84/1j38ddpFuph/xt33dA9mckU3nmMg6VmCjCGv0gAH9CD9cMnGg2+lYL1ecDgLj7DUmTrVXH
	XOcGqFcs/zz66/mIuESy7EDlbsoBTJXToPLgcuZ/aWkUimth8qMY16cxykI+wrt70Cu5YtRRVYV
	rWFLTTApMf8AxdDSNzE4zPylTueE4PR55k9ybdTF6JAafY3XNpa9cINtWYuiY16Op7ojHlSZ5R5
	6y0YVvmBF7d6T3Z9LhMh17Eg0TCYPlvI9U+ndY0CgeIRFLwCR+dCdF3Eo3XGD99ZhQ2efqLQQHr
	ggN4vuDdLt4T2WbGkDWyo2UACJrImvvofoAY=
X-Received: by 2002:a17:90b:4ecc:b0:3b5:3606:510d with SMTP id 98e67ed59e1d1-3b8e9d2be53mr645260a91.4.1797081828060;
        Sat, 12 Dec 2026 05:23:48 -0800 (PST)
Received: from [192.168.0.102] (128.225.212.35.bc.googleusercontent.com. [35.212.225.128])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448b2978sm236568b3a.15.2026.12.12.05.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:23:47 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 2/3] usb: typec: ucsi: gaokun: Validate port updates
 before acknowledging them
From: Pengyu Luo <mitltlatltl@gmail.com>
To: Lee Youngjoon <getfeus@gmail.com>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261205002923.1370-3-getfeus@gmail.com>
References: <20261205002923.1370-1-getfeus@gmail.com>
 <20261205002923.1370-3-getfeus@gmail.com>
Date: Sat, 12 Dec 2026 21:22:21 +0800
Message-Id: <179708174100.96393.11764144456235713079.b4-review@b4>
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 09:29:22 +0900, Lee Youngjoon <getfeus@gmail.com> wrote:
> diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> index 8b322ec4a6b4..22ffc13c49df 100644
> --- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> +++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
> @@ -274,7 +277,7 @@ static void gaokun_ucsi_port_update(struct gaokun_ucsi_port *port,
>  }
>  
>  /* Return a one-based connector number, zero for an empty mask, or an errno. */
> -static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
> +static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
>  {

expected what? If I understand correctly, refresh specific port(idx)
or selected port(idx) makes more sense. We can talk, if I
misunderstood.

BTW, in the past, we used idx as possible, but we mixed num and idx
cross the file now, can we unify it?

> @@ -336,9 +338,9 @@ static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
>  		return;
>  	}
>  
> -	num = gaokun_ucsi_refresh(uec);
> -	if (!num)
> -		gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDATE);
> +	num = gaokun_ucsi_refresh(uec, expected);
> +	if (!num && expected == GAOKUN_UCSI_ANY_PORT)

As I said before, I hardly remember the hardware behavior. Is there
a way we can observe the usb event with null updt bit?

-- 
Best wishes,
Pengyu

