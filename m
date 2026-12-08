Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709881;
	b=Kgv1EFzAL3eYoAF11LkeR6zkXH+0jd3WXkQeXGOMavBaqALV97xpFUdmMrUJwlAh1Hc4
	 QgBEC3PT5yae7dxJ0pib3hNc5QORzOW5xLSGAXA7Hj240Tlg+zcWc3CWgnpwkjGeUvH9+
	 XN365iIVsna7AFHLXSwiwRmaaosysuy1+liPXVpB4T33rZMPHcWEnRmLU6KtEkWTpWgiM
	 b/vdX2np+J55BMta20dWosUeCj9aWYKGEFTEDmwjdMROhYW5IvtwyQKraNVuzdIbbjf5X
	 HvSGTanq3IIrRIoOiRAl3qcnvDNc6F+NwdIUjPRd7zVQXN8BYLxmjBBO3oevmvbivlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=RGtg5WUIrbfwnz/fj10nfeyTTX6Ct8p1wVn5HX8iRZg=;
	b=4+OgJ5CeN2VzTmYz+RV9cqxMv/9UyTnutDVK01P5pvV+Pjvvu51LXGhLYlCMtxH+68Lx
	 7nShvXirHjjRr+bR/+0XzHklgl5ElBsTNIou89aXI/wErlkB9NNZGuxJHsbo/cpgbEZLz
	 JxUDQbPBnLJWyWFQl1NxsrEeDW4DX/oDvB9DI4Ek86HjoNAT6LmBj3BNZ0RnDg4aiEzDn
	 mZUChYSiixM2TtNGL37pD9SzQdMK4dEMShNTzN8bzEe/4ei85pQqkM5yJSh9Nb86AOjmd
	 hWev9ma4UO05KW+EMzDRUyUpMkt7NJTsJ2ZNmN/RYJcQte9y0Hx36XuIE+rFOuc/ZWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uAFz7/T0";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD3C606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 06:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uAFz7/T0
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso2525688a91.3
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 22:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709880; x=1797314680; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RGtg5WUIrbfwnz/fj10nfeyTTX6Ct8p1wVn5HX8iRZg=;
        b=uAFz7/T0f7ZcM6MSXzwgYOmeC3YtyLuR99U2m5Ktt4C9H2lIwDuSC4zl2jEhMtfe0x
         5vEF0kqHu2q8/8eBfM6swpU25b0UXgNRv2kj8lhLSOLVy5JHpaKsfqpi2bDrscMTkFwI
         6feOyM2UjTCZML8tLEi+j7u47e0DxzYqNa+9QZ8ysnIXBzrdKQcwZoivEejYIbc88HhO
         nQhVDVBsa4TjAUbNrKhp0CfaeEFqCWdodQj+bGfeSyWKTKwsnPt+1Hb3WQl8DlWPKOy1
         SUCQFpxGFskQv41jbtEepAOzu6IXNKJQnT4ynf3B0EWwMPmMOOrNdzryyJv+YrkadmDZ
         wH7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709880; x=1797314680;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGtg5WUIrbfwnz/fj10nfeyTTX6Ct8p1wVn5HX8iRZg=;
        b=WrSTj6w9AaDdt6gugU5/iAjxaEQNrpkZiW/USdhPDYFWvLR8oOGGDwLGyM4w35iiYB
         vLcfXFRUfvXtSFPnEKIUboNUXqF5qJiWqTUV96bBCDWPD4L8UNGdkcjiYtCOXmp+xOmO
         shII6Cc6kqrbS8MfXRbdVV2XTQNC5jhwxZZZTOuYoEBt/BDmWfVsBjir9iZJ/u7CRfW1
         n8z8N6uYFg+djxTQbwOsTT1ZCGIE8jSBJo9xBXa56b1WXQe4Dc+i+5Qgyay9jnDC2hSo
         Rcy6hVWYAxlQZIWaLb+/PuIlTFifXPRGGiHJyCvfoRu3B1p/8dt1jS1ypJLl3YWM9ywW
         SF5A==
X-Forwarded-Encrypted: i=1; AL+hErFQaUGq94I0BT/7DQ/mKeD1GogCOPftHukUYy+F3ZVlRc8vI2zUHEPVEmdD/IbMVxP3kotusu17mkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQKuJoXOTvueFum5qYsk6KbJXiU26l07ImgBgi3DVxX7kRa0Jv
	q+EM6Z/RIwY6PWHe6azsgD/wsBPrwMQVF/WGQd+BW9sBu4Oz9ny7y2E=
X-Gm-Gg: AZFdTZcR0C/JlTjuXouzmC39acUdFdp3oFiMGJgb6aYcEezrt4ieRWoiOrTZfclQmtF
	JHzKQ6PL7RTVKUUG1R7fuKiJGc5r6ToPGkjF+RbXPByYRk/wOAQFmZvV1+hs3l85wSuO7Pxtdb9
	56AZExFs4r2oEkQ0HwiHX9/PowQrXTclqd3S2JDTkNIoFTmKVzHLApDlMp9W7Bbrxt2OgH9NkYz
	ACj5BbQFSm9emGLX6GIy7VCDXb2W3CWHIIEm8VzoIrT3VSBoHr+fGMgIQP0uPuq7oLEI+uEmHFO
	pdf8Tmp0Kfs6grDY15/3ibqG8YMWAc3UoStinL5crs6gerf3DrwQJpJqNPbZRSaw3n3tEP99rzb
	ZJjXhch/yD/9zOPkFPBHB+jj4hq7SW9JIbbsOguElgOIKoCE7sHdsLSyou/qk0VdMDZbpUa8KPU
	AlYFZYFr0oqWOE67UBfGkHR7A+ScSS1WqJ2iy7b9Wk1NG3poJAYw7YrdOkJHxKTQ19N+7/C5cIr
	THJX9Q5f+xTFh9ECv8JttqWS4qEgENOzH6Efr2V7k0xIoSZe0mPwjNg3Kq2tqdsqsHO2pz7Sg4Y
	kLL8t11TPXXTXOXtqsRSjb9KrFijPB4dXYVwx7TZ4v7O1Ot53wrvcaYzAzkJH7/GninJRME90M5
	qYN/9zKg21lwUCPTlUDsXRj50kQpqXZg=
X-Received: by 2002:a17:90b:4404:b0:3b4:192c:a4d8 with SMTP id 98e67ed59e1d1-3b5e0680dfamr11950645a91.32.1796709879971;
        Mon, 07 Dec 2026 22:04:39 -0800 (PST)
Received: from [127.0.0.1] (ec2-16-148-120-103.us-west-2.compute.amazonaws.com. [16.148.120.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84c98a263sm2258455a91.2.2026.12.07.22.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:04:39 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v6] usb: gadget: f_printer: leave in-flight requests to
 the completion handlers
Date: Tue, 08 Dec 2026 08:04:39 +0200
Message-ID: <179670987917.958.10145658306122598159@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <2026120812-confess-perfected-e348@gregkh>
References: <179664282351.999.17952148785051709278@gmail.com>
 <179665041689.952.4635177218870169882@gmail.com>
 <179668436158.980.10879697130268249718@gmail.com>
 <179668897404.24219.9430274615838262356@gmail.com>
 <2026120812-confess-perfected-e348@gregkh>

v6. That line refers to v6, and it should have said so.

You are right about the hunk you quoted. The lock there only publishes reset_printer, which is a hint for an in-flight read or write; nothing depends on it being set before the endpoints are disabled, so the lock was noise. It is gone, and v7 is smaller than v6 rather than larger.

I will keep to one patch every other day from here.
