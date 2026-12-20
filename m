Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755487;
	b=VgKaVPkY3N+XxIUBYDzTOUfcNAmlTSCKiilg8IBVCnC4/MKAOo//L49jy09jRf9/NAip
	 y80JSgyl1UlBb8k8isv3wqex2xsLbenQpp+dWroARIejchsI3nX7E+8p+Hh8rZQUymuEg
	 fpAQIrATAqM7N5TVuJ442VdMtgwyicD/yXEOPSghKtAlSl9peCxPlfKb93WPvqPxwu/Zh
	 EJKbn2+PUbVY+7QDtjSZ7wBMq0tms/xkLBR5jgc2jYgy4kbtRCl+/U2KouJIUePqht3JS
	 pb4OZWVggPDdqJ7bVi5OMtNE48cGkvjwh768advRkqw2A/ND66gYzmh74MTRQhcoSUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UBUuVyQjNh7FPG///SuQF2NRh86jWs1VmQCouLv0qCE=;
	b=R4eLg9d5WUExN6GkR3csw7qIneo4U4gut8UuCVZehD2DragWM6yWc9eDnN4tsJ9h5NqB
	 A6zynN0HNXwaK2d13zZULPCxB8Dt/M2vH+cBhgoW43oDw2gd0+sAUTkyBQbyCqqQlLBwZ
	 QYDIJDb9FLhWIwqjuGWtUUL1HHNJy/eZLwn1hnFne7eTi0GurqzPiYDhBFJAkStPaTcXY
	 UekgBeEp+yHkE/nZkwDz1GQPcrvtBEBaUx+8nGClCX5xVx29pW1kcRDNARYLEkxMc7fvY
	 u9VRs218jT64Dd2kNsPx3tUFfiZVyrvhFMA6y/EMh5MCWaT1o14KSqQrS6kh4ioxffQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lxepfgbk;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2754F606A325
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 08:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2754F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lxepfgbk
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so4235462eec.1
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 00:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797755486; x=1798360286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBUuVyQjNh7FPG///SuQF2NRh86jWs1VmQCouLv0qCE=;
        b=LxepfgbkGq6yD34r+iq2nACjYjnHf64DNdckARBMWLYgZzrRZVZFC910a22Y2bboGG
         SsFpbJz44MeMle3h5v8hTdTR71mjBOcYKZkP9MpPwqJLYLUcWfIwSEP+coHKw4sPB6E5
         lZWacyq2n8iYaOcSIvdLvpOJZfX00D2KnRjJSoWJwXccamPKtlsnzAc3G7KznFPRJwkS
         5XCg87yE6i6lNTKOBxxCWjpEF5h7if+Cu33A+0kzhNKlaq9JAMCewcoDPuYOU5/ae/WW
         4fKhyNoHfTuk2nNKnWixd9HA2G+AgHtHrQ1WbOrY2cQFooHUu6kbV72vpctpV4y69AO2
         8zWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755486; x=1798360286;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UBUuVyQjNh7FPG///SuQF2NRh86jWs1VmQCouLv0qCE=;
        b=oImfpwoBJ8H3A+xeiNtT8MgvsWdEWm6Dqythb5iketDjKzizObNi0nLz/vYAKZSlgw
         HiqDQv3ywIQ2S+aostPV6MoQ/AKtkPRkUNpgAXDYU7rKkssPYg89bhF5YwgcdJG3FUr/
         gaLtOigz1kQxhx2z9lRQ2wJExDGTUC5hewiVlL+7DyP0IVYtExpVFH+oDhW4l0LUhRtU
         iubXHxGguFbGSCnTrw22nCoa0qvhxl54pyv2CZfQKyTkTZXlWWWgKDlPqyD7uQh84lGc
         TNkW147BObfwldPeIoqXpFrRiOc1320rR5a0oO4vOHCuDCi7m9MRFXGOK7ONjC11zqx3
         ZDTg==
X-Forwarded-Encrypted: i=1; AL+hErHI8K+hGOPYe+0CCz2sqqZjeX2tt7OMelNkPKGoryBYjUxcO7z0LjIl8a5aUSG2pwdeBka79gAL6cU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNd598KwfAC2MWr2ku1/V0oiVN8AJT7xRYsDw4Nhph7VvmQxqY
	yZF5Ou5b7XkP6vM+Y9Z23oAqK/AY7s5Kdh7UdwUzWNv6K5xjt25GtXAT
X-Gm-Gg: AZFdTZevz/noN9TdQYuOSoBqIjPvwpPzi/auh1YwCUzK/MXU6zEwL+lrqVVA8iK8TWG
	VEwwpIDXMrtjK94ye/3Jd6aVl9EOb5TMoaQGFCnoSOsJZvxQXbfte2ZAhqrvVTjBC7sQUfQwy0W
	YgOXGyHDfgaYg5iarDb+DvND03U0w3A1EzzQMqK+/8fq7TSoIgmoEQgeZ+NEaJu0rhrF3wdphea
	rncMWsziIQKfD/ud7QerWI1adh0zla5FeZpH+yZYMnqpb4n/OqKmeAxd8TcccrvkHoVrdUCZMXu
	E0BiopOOqqlWMr5YGpOGIG19bqiIuDueMr053k1VHjn0pkyfYYdm2c2YkXhxrNecjm74OuGKfCv
	lrKXAn86KnYOlTv+mvL8I59mCw77VNfXeFmg0shDOM8USz15/QNZSYD3VyHS7U3tg5IagTl67Q5
	D7vNK5k1YjGBCQjL8OaPkivAnwefdlqhF/RzE30rHSPTmVf2kH7FrbFkZi10InEkAJqTKfXBtlJ
	2HkrKEEDCOBow+8iGOX8c5n1pp85e6vWPZlgiGz8MKBjNwL80YQJvxObz38X9DX3FubMeWCpI9F
	QvdmWl/LAuS/2FxCqwX2zypWrtUlQf3t2vKGVfGT9Zyl9vNC+edI2WOL1YeBXULW
X-Received: by 2002:a05:693c:2295:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a9a392ee6mr5648837eec.25.1797755486194;
        Sun, 20 Dec 2026 00:31:26 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm13260660eec.14.2026.12.20.00.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:31:25 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH v2] driver core: bind an already claimed device even if drivers_autoprobe is 0
Date: Sun, 20 Dec 2026 08:31:13 +0000
Message-ID: <20261220083113.59062-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026122037-entwine-varmint-6914@gregkh>
References: <2026122037-entwine-varmint-6914@gregkh>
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

On Sun, Dec 20, 2026 at 08:05:53AM +0100, Greg KH wrote:
> So this isn't a "real" issue?  It's only manually triggered by a fake
> device and root permissions?

Yes, that is right. The crash needs root to write drivers_autoprobe while
the data interface of a CDC NCM/MBIM device is claimed but not yet
registered. syzbot gets there with an emulated device, I reproduced it the
same way, on dummy_hcd with raw-gadget, no real hardware. It is a NULL
dereference on disconnect, not something an unprivileged user or a device
can trigger on its own. The sysfs race from the sashiko review can only be
hit with a widened window, I could not hit it on stock code.

I have said so in the commit message and dropped the Cc: stable in v3. I
kept the Fixes tag, because the bug is real, but it is fine with me if you
decide this is not worth taking.

> You can agree that having random boolean values in function parameters
> is a horrible thing to do, right?

Yes, agreed. v3 replaces both with a flags argument
(DEVICE_ATTACH_ASYNC, DEVICE_ATTACH_BOUND_ONLY), so no call site has a
bare true/false any more. The v3 is in a new thread, with the test
results in the notes.

thanks,
Vineet
