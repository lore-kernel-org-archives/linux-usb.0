Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796344951;
	b=JItjHQN2Ofvdl6+CbX5gcZH84Q1iXbTxI3eQEpLKIqq/dXhpM6v5jC1YAaORoNNg8w5k
	 pAhIGVn3oy0c+0ieB9/aCWkfA6TNf9DmxNxmAl+BJGuYpOcLwgq8UD+kiKU/nWc1YB+aK
	 nn/ex1oqO8hOpdfDMFrha7XgGLjFLdpu6ew2MNl0E7IUdVAydVaPKYdjKlPtBajsSHDTw
	 49SsBVGNuWumAOLW2n06k6rOKQygMaLgvs54XpCq84EGeNbBRU+D7kM8pT4/H+9b8Udrt
	 UQl2cN2L8ED5vmMXiJ8jRrAQTdc+ZV1cqNPsPGmYjflT1sZz08/tWonMR7uf9XUMbEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eaf1UaXhJrasCex+YN9HvZvH3YpXpewDQLRhKLBgcAs=;
	b=QwkEX4YDzcBtsWgRNdzOrla8bPO8EsV/nXeTSZ2tZn71zgqyQHU7SAELFFIPUkeKSIFr
	 dLYqoQOwZEO8BL6D5CaU2Au5sagQ2HoQYY6+eQTyD0kEQlCfNnbOa4pvfvEDh2xsXjZse
	 PxtDGujTjb55DBC9q00oc+XyWf/TKQ3MUBPXIk0SLMLUp+0ydRyINADD0WOE+2jC/wqqI
	 kuN/tqCKaZSjxcXwW6KBrTaFa9uPYUyy24SsvEU2sTwc/LgectgNPHmKHe5rMbOAt+sTl
	 ecf0gz77Shz7ggyb6f2apX/3LeGHz8Sc2JFCXO9s5o+w+iAas+xhvSAZ0Yz2Q0Tpmxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ANK/QOtK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADF7606A322
	for <linux-usb@vger.kernel.org>; Fri,  4 Dec 2026 00:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADF7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ANK/QOtK
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so11534615e9.1
        for <linux-usb@vger.kernel.org>; Thu, 03 Dec 2026 16:42:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796344949; cv=none;
        d=google.com; s=arc-20260327;
        b=qn5h+v6ePePfHILPngzxBvBiFhPWIE5NcMOyl5fDcHOyPY6vBh3cPFC8oA+cUWM2Nj
         dpm1I+VVvEvTL7rdg70VZgmQFRrOvVodu5asQ1Wl39AFV5j4vdsu1D8Iliw4vB7C7j94
         JQklQ31JKD7MworZyr1uQ5/LHXK/6SNyvXR4fYnBUerrQNQuiHjTVp77c7Gg4yb5cMIE
         /7omDIqVqxRujPnAhsYvgrI6dtMi3p5f8V/ZgYib7BGanbZJgoPvwCJYddmwKA1tHlQo
         g8ghkx50RffXkBBliNhX0isXV8+kkNKOjGaoNmt6V3Ev43B8JKBlqzgkTaQtqLXRoYbw
         SCYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eaf1UaXhJrasCex+YN9HvZvH3YpXpewDQLRhKLBgcAs=;
        fh=W2Gyzu++pz0ve/fI0SqGyOP4LsnmG6xY2tdSywR1Fb0=;
        b=pHpbDSPqA8BS5JJrj834kDeeBpLpeD0kjYO000wF1UPJKuh+Yzjz7SLvdmJeClasR7
         ApnVaaB0z69IRUaf9tXlPbnqcGKSE/HmRwel3O/8RTnH/mWAKO1P9qZvFtPb+QyV0N7V
         Gi6mHJnNPF1XOd0zSQaKrKcUbJPs5EEFIvhB7jdBo/AgMCvjgZDr/V2uIIpE+KV8iOkG
         oSEb/DhAj5/YazGjG/9lGSWOgmzgLkEM5wEAJueDlAZr0TtZORBa66Q8chaaAUPJixKD
         wVcmdba9S0X4plOGqqWlBUSWqhIy0/c5Z0/PvkquYfvqBuXsKWakTcn0rlo39+cEFkM0
         H0qw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796344949; x=1796949749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eaf1UaXhJrasCex+YN9HvZvH3YpXpewDQLRhKLBgcAs=;
        b=ANK/QOtKxKWJoAdkBhEihCJ25I65aSYNvTLgzOg9cfntZ5VrbqIKNzVsS/o4V6jktQ
         MVjc/+b4zNcXL/4mACuVN7UzL+NaMXYq+KORcumHiP99st/UCRNEdPqH4B8+m//ONYyj
         gjRmrbcsjWW7Y5sWEtbwf+lju/cuKQcHa5zd7gIG27InW4o3122hXW8AiUl/OjC3Qu8K
         n96uXuLehXd/t9JWOv19RjupwLBUfz8/PUihGD9hOmxtBMjbYUz0Jw2t8aYo0TDF+YsS
         q4KJMwpLZ6t4JVvbArfQR7nw9CdXnQoiIZaPr9jNqELDxfeDZgJwU+rog9ZmASS1sLNb
         7yag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344949; x=1796949749;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eaf1UaXhJrasCex+YN9HvZvH3YpXpewDQLRhKLBgcAs=;
        b=DEKVEHLXJtnRDm5fIhpGkpyRPYzANZLYkYyV38WwzWULuSEmBvvbfYKJlY1q3Efvum
         mB9MAMNdyCXNVoxzwGcbmdluK2LTeLh5ePeVn9Vthb9Y54fBHjPN4s3xffhkR9NPWu5X
         3M8XV82wCqu3dOLU8A+F3kckmv5m1bHSOr33prQ0PfPEjvo7Hc+QEQ73C2IQsxR/IW4o
         uiiXivJzHqT7gIN83tYZY2wMvab1K0rQECFBBYTW9nngTWYFKB2GIDpHx94/kYdxwtIi
         HjqCe4f2fPgtFWyvMXC4uuDMuuvDv7vTfG2mjaRTgP8yVv7BUCpQZM6x1GTdWC5UukQ5
         eyLg==
X-Forwarded-Encrypted: i=1; AL+hErENWWSWaPtIQ3iDfQLO+9oeRvQ/394qfvIRHUvH51lLqqKdRa0vbovSF+sIg24YKGLWrOw+0mwmyP4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PmPKBev2VHLg0qMqU0zDy2nwGch1AxTownfxdsNh3XurtIba8
	YktDXGxoUmkrOHtB3VssyKCq50QSok7jxEr2mM9Bvzvhy7ll0mq4UouxrR01L28nthIjcel3HC2
	sTOSsEyyzmOPABKgP44DDAFH2nCeXUuZuw4STochX
X-Gm-Gg: AZFdTZd2fUBSyZLrj+Arx0QtNch56CfC86xVdIhKZYCDcDJXuyWH8VYKWQ+rH7TnJez
	LQaOSEHZ2+qEfjUJ/66u6d22DXc6Xvzy42YoikE70gRL6GzvCWRbCnzn4hjLz7ELnH1SxI8Quaq
	+lV8q1LlwQCcFrCHO6Xol838EeTHgyqLKgjE+suf1B90N0K9nGswwaAO4rc4XZjlaDEMkx9TfId
	WKksSjelJg172uUEavQYJGCfpuW6SZggs3PY3LDxlJLWmz2ofAgDQYtFnYcwTOIdols8l5TyDgI
	sCzuw4diGP2Tf8bgqgikBdLjf4DQh5/xCZIw8KdG4Pvd08potoDdYWILkzdvEH7FPvgZzSRd4hc
	63k653CL/UIVjZeI0tsHBjjOu4t7alhqJr7o0Qomvv/HqgDy7r0rTQzf/bmP/piLsjWw=
X-Received: by 2002:a05:600c:45c3:b0:49e:65f2:db64 with SMTP id
 5b1f17b1804b1-4bbeb851340mr6232835e9.5.1796344949201; Thu, 03 Dec 2026
 16:42:29 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203224544.3225503-1-mattedavis@google.com>
In-Reply-To: <20261203224544.3225503-1-mattedavis@google.com>
From: Jameson Thies <jthies@google.com>
Date: Thu, 3 Dec 2026 16:42:18 -0800
X-Gm-Features: Aa3M54q2jHbq02ehiTKEPiEQR8wOEsQI4bEVvuWZ2e8vUBGrhOzIXqhVWLWQnLY
Message-ID: <CAMFSARd+r=2B7pYqbe_wgH_52tPTGQ-kuko-xjcFHHR_tkeB=w@mail.gmail.com>
Subject: Re: [PATCH] usb: typec: ucsi: Defer cros_ec_ucsi probe until EC is registered
To: Matt Davis <mattedavis@google.com>
Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, =?UTF-8?Q?=C5=81ukasz_Bartosik?= <ukaszb@chromium.org>, 
	Andrei Kuchynski <akuchynski@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Benson Leung <bleung@chromium.org>, 
	Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:47=E2=80=AFPM Matt Davis <mattedavis@google.com> w=
rote:
>
> When bound via OF or ACPI, cros_ec_ucsi can probe before the parent EC
> driver sets drvdata or finishes cros_ec_register(). Defer probe until
> the parent EC device is registered instead of failing with -ENODEV.
>
> Fixes: 40b17a345d3f ("usb: typec: cros_ec_ucsi: Load driver from OF and A=
CPI definitions")
> Signed-off-by: Matt Davis <mattedavis@google.com>

Reviewed-by: Jameson Thies <jthies@google.com>
