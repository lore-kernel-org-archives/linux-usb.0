Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005077;
	b=TyZXVOO5/e+mkMZn8h9A/RtCw439Gx96/cxis2Cj0goshXEOxIoxUE0O1DUhiMFfKmp+
	 1LBlW9awTN/wVzzPEBj2S3Gcfc2nXfKJ1yQyuv/d0z/iq8is6XmC+ovD2hy0Nv6LWEklh
	 ckwM/t+9GNJI3/rE8/cOiRkW8z+44+kGq2UaS6DPHkA/1NfkawdjqJS4dNeZt/bb2L6O/
	 YCoD+OnVwYYD16P82Tfe9T5/P4BqrwjFjNOlrH34X4KgxE42sNltqELWTG44orbnrpBnK
	 5xfS8TrbF6ePZeDf0RZ3emyLdoz2migOiiO/WngtovUDs4XDMna+t5yaoq5XBYS4C8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HnCbo4frm2YO4S98JsRjhHwg5xvlwKeh/UaURqll708=;
	b=hKIyy8Swk4dEV4eaw5nOC3XtSk4/xp/F8CBdFC6DRWd/AEapypkyHzf+RxWPsyqbIE9D
	 nrCoRjAsBcd3OyrXf8IPkt0y93sgLuLoEigcb0si0Go7tZ9eCkrDWO/rHspHdAUuIlhjR
	 /GEgUvDYeTG9IAvvZtz5wmqUWk/pabB8OSDo9qWF9Y0SFA5wIyM6LUzmKEXxXr1kYcmni
	 8bqNyhkbFPCb8P7tPk3CW5EqwCEQLxnxBUq6MplBgw5LR7ZT8Hb0B8a+DWls5qg4YRyv/
	 GGONX7sZXjRhgmtXr+Xy1RI8vAeIULovVRWz1L/Yqxukj/hLAAeLDjFpiSF/+B+8Cxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lRXD/ZKS";
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C11606A325
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C11606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRXD/ZKS
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4a85c656c58so451175fac.3
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 08:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005075; x=1797609875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HnCbo4frm2YO4S98JsRjhHwg5xvlwKeh/UaURqll708=;
        b=lRXD/ZKSBSNDqwby0AI0VopYJVsUrXaOnXl1d4ZCoJXgNG8szUUAX5fLNin/QPI4jg
         R0N62lwr+h8Ui+aYHSd9/CPDzuMC6a/pY2/IinmRhZV0d5oQcfouMiZB7D2r84u72B8C
         V3dYbM0tUdVtAdyXc1/uMWPt5kk/eE1v2XL630Kzc7MCOnDWn/AADYke0/cMHPfeYVUc
         3Z2RyINyTKtBVaY7p9SuFU32LlqGW652b4Rlkx+sYG3XQwSd4NwHh0S3hETBPKyWBdwE
         cXNvG/JcVxyyGGDc5Q72ec5y1R2zVY3fxXpYvycuQCqt5+6jr1m5n+Hh+g/H3SXL+x4t
         Zc1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005075; x=1797609875;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HnCbo4frm2YO4S98JsRjhHwg5xvlwKeh/UaURqll708=;
        b=Qm0ufw39+zjGDVhqtZRBvJiwARM1P2i4Vp2UK9ysXak1WOCWavh2opE4U8959E0IbV
         JkEf1aEPClXEJrAUPxYaNOsgHfo+gFRjNd5uipN8a8VcIFyVR00pgktoxPTTHEwdhDHo
         35h8cycv4hNxTjnaI88K3Q5tnjpK7z7C79ZThchFC4bsFN9dy64+W6RMsRU5NvPHRKF3
         9sVQDRn58EC+03vryVMVmLGMK8ENhG5hoswihd/l+qXDdh/zdal1IpgIME1zJwnF9MIc
         x8EM1fri+7Tc0xqeU3DddwyFm7sKi+FFEO1pwP8Jy92LygaCF397bPqkdH808teeQytr
         SyZQ==
X-Forwarded-Encrypted: i=1; AL+hErHTIOHpQ+2psQDqQXlvU2z2HtJ0qQ4p+rsxwF6yguVSwgk5wRNK55+ZCuxeb24kFHaRxwi/ljzABUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2OxwaAJV9S/4qGCifALHqhYO8iB+aBM9HPPliw8oLSUXgKG+d
	Pbz8fiP8OzB4bXO0XNExhi4+Rg1jDeS6JT7mPJK5Slaq6JR3YPfLZHaz
X-Gm-Gg: AZFdTZfkxQn7te6ViqOAY1cq5aOfUGTf7RdxLkAzeR3FR+gR3YXrvuaUX36INOK50d7
	ZRnE2Cj8h+OV+d2+Ge7kPTqOh+wM7vpcDNHxP9kWQG5lXu8dQmkKmbVTlSKyFG2DYkoaGM3UTf3
	qbxRBEJ7w7l8dpeGEem7+jR/nadRylmTPzp9snojgGzZ9QBnOdzfVxhwMR+3fhGEAeIq0G6ss2z
	Qfelajkd6d/1G+vjQUl8IslLd3A39qvfep+pZ4O35f1FKiDSBuKZNA1QnL5/llTFUtLiHdzi8Ve
	hMZbslrBlsHXdltEHMbCSvDIdjQG0YzqbAjydGPzDSFCJoDlVy51U/Yv+i5EH/fuyZdEs1tafET
	JzpBVu/MiLHAPQqnaQWitk0pMKJHDqWWp9VBDI+o0oQ0tvwW5ds9ZmLqF65WO1MVVEK7L3AuDxd
	sVnTczmUvZjjgfE6WpKACaoPM25TU9pioLKxe3hc0KybJn06YB0sJa+21VhgnCwqF9D25JQfFOH
	XSMfaDf0QascZTXWAyfeweecMrN1uDlnHlaaxXud1QT80yJUoDgQYWVYVRx++3+cMXTawVi5S8s
	U6+4jNEB2rBj2eOqDHZEz1ZL6zzKfOdOT9zFSkcaAHAlg42qjRsDnEdMRUjrmA9h8JAEpvgN+CN
	XCGZ2Br8EMEsIpII0lDe+ynjGVbsqTSSpw77bC23dT7ZnpT6aCbWy9KbxH92k7bd5NJ2yOaSPlr
	hbgAeA
X-Received: by 2002:a05:6871:8a6:b0:439:a524:a29d with SMTP id 586e51a60fabf-4fabe463663mr2602317fac.1.1797005075489;
        Fri, 11 Dec 2026 08:04:35 -0800 (PST)
Received: from localhost.localdomain ([68.38.193.185])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm2183446fac.0.2026.12.11.08.04.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:04:34 -0800 (PST)
From: Chinmay Singhania <chinmay.singhania@gmail.com>
To: Oliver Neukum <oneukum@suse.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] USB: cdc-acm: do not delay TTY write wakeups behind RX error cooldown
Date: Fri, 11 Dec 2026 11:04:32 -0500
Message-Id: <20261211160432.89872-1-chinmay.singhania@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
References: <20261210164524.16269-1-chinmay.singhania@gmail.com> <dc60ce79-976f-49f7-8e96-288df8296b27@suse.com>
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

Hi Oliver,

Thanks for the review.  Holding the PM reference was for correctness
rather than efficiency (from a Sashiko report on v2 [1] you were not
Cc'd on):

1. With autosuspend_delay_ms == 0, returning -EBUSY alone wedges runtime
   PM: rpm_suspend() sees pm_runtime_autosuspend_expiration() == 0 and
   cancels retries, and without a held reference nothing re-idles the
   device once the wakeup worker runs.  Holding the reference also keeps
   acm->control RPM_ACTIVE across S3 (otherwise acm_write_done() puts
   no_callbacks acm->control straight into RPM_SUSPENDED, allowing
   direct_complete to leave runtime PM disabled and fail woken
   line-discipline writes with -EACCES -- which also affects leaving
   wakeup_work uncancelled across suspend).

2. Checking test_bit(EVENT_TTY_WAKEUP, &acm->flags) in acm_suspend()
   mirrors acm->transmitting for the window between autosuspend_check()
   and acm_suspend().  Because RPM_REQ_RESUME is already queued on
   acm->control in that race, removing that check from acm_suspend() and
   relying solely on the PM reference works too.

Would you prefer a v4 that drops the EVENT_TTY_WAKEUP check from
acm_suspend(), or keeping v3 as-is?

[1] https://lore.kernel.org/r/20261210154209.78149-1-chinmay.singhania@gmail.com

Regards,
Chinmay
