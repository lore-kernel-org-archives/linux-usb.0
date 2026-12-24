Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140087;
	b=yN/g8rOeY8x3aqkLlEygfZ3Cv/4sKg0QIY6I7FTQzRuzKTpP5Mm6r/RzIP6RqV8W3s15
	 8baFyMgXRSNScwHKxfrO8ZWLL47VxM0B5L4l60lZseLOmax93v2S41K4hkaem1YdKwvJf
	 PmtagwptG3sU/xrWOF8Knm3gFVXV8nuZ9OX1E9Hu8iBy+1LJywm9EaULlf2sjHfPuLtVF
	 5FyMftaB33VvF2k5ODERUN9aK7qSwh2y3/Hv0upXn73j6l3dgE7wZfbMqqXWzz5/H1Daa
	 wI2ZEiN/Q+7n8t5MoYb8L4cf1OF+tsNv2jG+NDbsJnhLMuhhqDiBfnGubBh6wLYLdEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ofYiWLRcGYJ+J3tUkCRmWzXm9JJqxYBjQcTYjHte8Ig=;
	b=U9dZ2rfOK3PfPt2vClmdJpDyK9Ocv9HLY2ExSq2xBSRZL8H6tmAnBn8n9HlsdmqVS5aU
	 bLt4I3VjK327DZUATGHQkvj8UEGe8KaWn0yKBIqxxX6tWIyUY3+4HHxJtQD3utMo2iH/r
	 vKTvwfvPG2ujdW/ytZyPCmvltUMAwB3QocK+qE86lhL1W0E1q2GzVhWqNIDPxzXSCqj9S
	 1ee+xk2mfJuogYeBlHH1JI5HlK5ZxxelPv9gd+x2t3Z3ek/Ex7MZmNAPFenhUCQhpG1lT
	 8a7Wkl2Jwg7B7gxbQaytHhivuzWz9v5SmiKduWZN6jEcDf1k+TQuRO+XcMIAw2KRjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lr2DC7a4;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17391606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 19:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17391606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lr2DC7a4
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so3253461eec.1
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 11:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798140086; x=1798744886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofYiWLRcGYJ+J3tUkCRmWzXm9JJqxYBjQcTYjHte8Ig=;
        b=Lr2DC7a4imK1RbAQtx9y2h4kCdZUGN5hfx2ma4CJpOwWujm1CzQNVBqzInhqxF8o2U
         Tv1prir6+ZhPfavRT2t9HRx4S76tC+OHwemZnwbsn/QoDnMv4EMNjlEw+Z2cq0FFfj24
         /N0Iy5yRAQZ5KoKwkIriReAuL4btuuSNitGBSGyGjUrUrqgMTa/NQqifOtkQOWsYdbfo
         F+kLgdQkwtw0VpHpSlbJk89c0x5hBFr3cR5qI4oUc+lf5xfRop4oMGg0/LnPgbqHP1EB
         WZMYsh1HADdE9oeJjDUa48YroCFSM4zpJjIRiDqWMkRaAqEiY1hL5ufrwdozKAHb7G7H
         a0lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798140086; x=1798744886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ofYiWLRcGYJ+J3tUkCRmWzXm9JJqxYBjQcTYjHte8Ig=;
        b=xjEKJ1rP+ZOwoPNMFQvEeibzj4YIXo7vGpscaq2+hIhDK9MBix5UUSXfv0dZvwXoTC
         i4klARbXUKwTsjOA8JWqa3/uw5TCB+RifN0SBpZMQtG7mqKQQZaUJrQ8QoA3Wcvx944m
         Z0KajJoG50+2nuzmOHw7kjfaAUth0YnPxwuehHK5he6CWBR/Q4O5L+aWfcRi9h44ML8v
         RbhqZznd8zuMX45gQuODqx5N5UB5OOKr6ITQ835kGc9v2n2faRqSAQ7iGTLxfTBoiFJv
         HqE2oqEdiWtRYly7V4Ujv78Awsbx3JNw/O3QI017AzuV0IkbfWprhomtF1FSZuGTClBh
         ajdg==
X-Gm-Message-State: AB4q+uHGguSEcOBXOWkLjykOKJ09IHa2RlK/GAdq6KW+bJHXONc4h/Lr
	zf7HPaPlYw+QqY/VeyU0NvMeDZmJWKsMjXKj44UWjKEmobvtFpcb/mFH8pBJF31tWIHX
X-Gm-Gg: AZFdTZfQ+/Eegr4uoupwP+eA5hcocx2Hh7ttXCzh2DvJ+ZsvOvHjfF5cL00E09cLCOe
	NKlBCalxVFfjtUqYmWpPa7Oi47XtksedM0HwZBZzhUyURxB3DmdLRD4ZR/LYjfk7x/4SjmpDKUQ
	+yoeQh4RAEj5nQ+8IWoV/DGLmaF368Uofwqb6CIE0F2OqPNLj17Led2nSpqlai7IyuDOhfokNB0
	38yfF339emoCrm9e/+cfHRDAnJ8DwUnV4buhfeCEVIr1xJpiakhMI4UXfrRQOfDSM0ws3NI2GQH
	hwG3AjOrTiF75Lz9/qxXYtDGC8DmyMRegHih7yhj8ZtS2RN0YF4ThZX9LJD+zpx7zrb5hgEnJ9f
	FDwS+BbHM4CUHbIb2SitA4oS24VReq/JHGLf5SFvmXQUgBIdoxY/wFDb+LHJBIvf+mtKr/WC2VS
	Y/Uh+xMwVD7Bsi33IF/JmUygYaE4Qd4k3S7KTuU/WM5RiSCBdmfKEpxz/zwlM/g/z3A1B5MDTrg
	QHHRS4RqGp8g+rTiXQ5U0UllO+J0dOua+umC/ZZk/PmMyri2ZV41r//RlC+89RM4z1rOkXYuTvO
	ZYT9YhOWT5XU7mw71Ndxq/ebzd8BeWrSmArqgqxA3q7fb9Uo5BysCLDuxLfr
X-Received: by 2002:a05:7300:80c2:b0:38d:1580:d24c with SMTP id 5a478bee46e88-38d15813734mr7382678eec.21.1798140086125;
        Thu, 24 Dec 2026 11:21:26 -0800 (PST)
Received: from localhost.localdomain ([144.90.86.124])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm57130019eec.6.2026.12.24.11.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:21:25 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: f_fs: Detach descriptor and string buffers before free
Date: Thu, 24 Dec 2026 21:21:25 +0200
Message-Id: <20261224192125.1030-1-zeroxjacks@gmail.com>
In-Reply-To: <sashiko-outbox-287453@kernel.org>
References: <sashiko-outbox-287453@kernel.org>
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

The f_printer version is withdrawn. Its commit message called the unbind interleaving a leak, but the request can be requeued while unbind frees the list, causing a write through a freed request. The request can also survive unbind and be used with a different UDC after configfs reuses the function. The requeue must wake a poller that already observed an empty list; a second writer cannot be blocked on tx_wait at the same time because lock_printer_io spans the wait and requeue path. I will not send a replacement until the unbind race has a tested fix.

The f_fs buffer patch only detaches descriptor and string buffers; its added comment overstates that scope and should be narrowed. The eventfd cleanup concern is a separate source-confirmed race: teardown and reset work can both put the same ffs_eventfd reference. The buffer patch does not fix that, and the separate eventfd patch has not been built or tested, so I cannot claim it is resolved. The eventfd fix must synchronize with the existing event readers, which use ev.waitq.lock, not eps_lock. The buffer cleanup race traces to the no_disconnect reset-work path introduced by 18d6b32fca38, so I agree the buffer patch should carry that Fixes trailer.

The earlier KASAN buffer results were not rerun during this review, and there is no runtime confirmation for the eventfd double-put or the f_printer unbind race. No replacement patch was sent.
