Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728131;
	b=2kt/755UbqmtiFbH+gE+EoToUqMnng1sHe4qZA8LBQ9HpBe6Di/7Z3/sqEEEpeoJk395
	 HGAcIdzHXVnlwFLPSB9lBWHf7A7NhsuPSX2CwoWDcvxTFowxBsYhbSKQa72BhQlvN5XNT
	 OVYRxpUuhYZxdoJat1+sFuAVXWrKcWMCvQtTfREKy5BlkqGhimMzXUZVgjf8LfrOJizWK
	 HeQF0iyAmtJ854ORPe6sa7L56l9bbbFRhiKxJE6vVo8wIwKFoh40TJpNz4kvypI1Qz8wO
	 rUEYYOk7nPw9E8BDCo1TN+p6xlX0K3sH+CRFAajsOD4fgqHKVVYZwyIxAac0sppeXPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LNBSgjopg5HhcV/S68nvwa5IkP32blGJsp4zAn7S9jI=;
	b=LrfCdGZUf7xCDul04wb1Shte6/JJEbVtEq9mGq4nUCSI9qUxT15JfoHXoMU5boDpc+wi
	 e68qi3fXiL8NXWVHa1F9iLsaMRCgbx6tA6ZRXY+VchfRo0zDcXZHRYRw8bh18BL1lbiLR
	 hXMOS2vhDAqks4Lm2ZLiy/h8dbiyzcgrIY45XEm/pE3zs0czTxTkFDANIBaS0/O7AswXX
	 tz4F5mpHUAMKj0bs081ELwA+mcMbJI5BJLXIwfARB3w2MSjxna4iFiMGmhpHDSAYc8Pc0
	 biPFBTCSQsQwAm8Ps07ROFszwpLxnMPoRGYN94GHLQXiQBlSkx+GEGQmZ6XYQfZOn0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EFiMJ2TB;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF37606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 11:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=EFiMJ2TB
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so2455069f8f.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 03:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796728129; x=1797332929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LNBSgjopg5HhcV/S68nvwa5IkP32blGJsp4zAn7S9jI=;
        b=EFiMJ2TBo+I6M9Rla6oAcfMKpKNywYgMjojo/R+pkekLyI9gOTC3tuyOynFUVGOxrM
         J5TDofzjiiO6OvZ4nEjgS956+ysK83wU+JLd8gKEPfDAeBJegtxiTpdiMS88QJhzwMwK
         ACV4wtQLvBFtqTvzYNaA9fBzvfQIoWtKuvSuDhurV9iLB3ow3zsfYHldCJE0jtAGg1Vw
         wjmYFzCCv50NtKskZvYB8BjV31qgVwh7gA4lH5jJW57pEUFprWgJVrxBzausE5IJyl9w
         J8QwMiIMj2zZK7e3jmOeOiaaPHKrCpeFlnX8uL2/j42f4wRK8F7bNZ2KsWLIgIcMcLiU
         wfDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728130; x=1797332930;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LNBSgjopg5HhcV/S68nvwa5IkP32blGJsp4zAn7S9jI=;
        b=WWAIMavoDj9PrU7Vj7+Ie0r/bgqKARrEuwihSLMGurZ+aWvP3GNbTeVcrwPFQmrpvd
         TudHaUtyYoPHWfCj4O9qb297PD8c39LF794aug9K2Dpl4TCO8zAdW/3lqTPEamFS8h6z
         md/j7CgYMkWPYjt8BCKRxrGG0ucw1MUzn4BMzgzoIt4LxgepRO5YRRjtfgi7kh4ZSgey
         wBvHG487ubkI8GRB0IrbUVZOu++aivNFtKkjQ7dRK8JYLh8KIls2lfaV7DTg7w17VUXF
         obGJiw79AZNSleLt6cANYS69Tc4xW5k2q29Na+hHca5Z+fRpjq94qpDInxDUElLI2Pq2
         5YZQ==
X-Forwarded-Encrypted: i=1; AL+hErFLBQfc/nL8WzHcM/to6WJ+/j5cbcnGLrKh2zeyNJVbZebeYwaYY0o25Zg37GxSmgsA4R4UOdL0hG4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIJVQGVCld0KRn+0ct/eoa6WvaEtsB3Jttao+t86RFSGt7AGR6
	FYDkVe1queGCCe4LgkT5nx15LUrlsjt9xdaCGYNqrVacmO8/9DU5QzfmgeQkQF4KRAE=
X-Gm-Gg: AZFdTZcKdna2/csCueV9QJJtf6GcByRBOt9q6sS3QEduFLlYSUizrlZr/7Si7twSt56
	A8jZ05oRywQa5b1jap+fYk71rPNAePJ+F1+Sf/4oNtTSO78agyRk/k/KY81mI19LuR18t249NyZ
	ovQ8AHCEQhgdG3rDCUfGcZ9w8HqPZRIgUH2DhCY2KI/wCbZ3SGGvUNyGTMsQdCEze+7VmwMt7qi
	blcFuSfLusY7IzRf+vyd1ds7RhdO/k5Gyk0TjgSXeGLrCCXVNPSydlQm9aOpVxKtzo8dtAQl+TQ
	s9vUSu2t1r3mu86lTdVayAMOdpo4LloRqg/qRcwmYZg4MVXxsh0W7OBTq6vYhfjsfEkiJPpsuBX
	462ckWUhih9XSEtL8qibYiqJ/vuAi7OkHDJTZavgXIZ0AMEM/5kzx7JtBJ45Qt+heatuD66KW8j
	Bebn4oCMb9ZAHmBqPkZhiVSjqdKevOeSdUoLk0PJoYj0UOt8pYzm7jANjuYbg8SWtiihjdNg+aj
	NMjsSNUbrEEJywPBn96UKR0rK0D4Gf+dYIZnC/DdXZRQnaiXlqvfA1fBcyGJgxmbk0dea4Atl3r
	3el4JOqhA/GjneUrF9A9pDU4bwxSKZCNVEEs8i6VvE0J8D6Jr7GK93cqYlJYao5eIVqK/IWDfir
	VNfpVk80qV4xvqQ==
X-Received: by 2002:a05:6000:2487:b0:49d:7e8c:e89c with SMTP id ffacd0b85a97d-4d1ebca0904mr26711524f8f.42.1796728129260;
        Tue, 08 Dec 2026 03:08:49 -0800 (PST)
Received: from ?IPV6:2001:a61:137e:e901:6a99:fef6:17d:44ba? ([2001:a61:137e:e901:6a99:fef6:17d:44ba])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm31581332f8f.51.2026.12.08.03.08.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:08:49 -0800 (PST)
Message-ID: <b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com>
Date: Tue, 8 Dec 2026 12:08:48 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Mateusz Sikora <ms1qaz@gmail.com>, Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org,
 Johan Hovold <johan@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org
References: <20261206001844.14858-1-ms1qaz@gmail.com>
 <20261206001844.14858-3-ms1qaz@gmail.com> <sashiko-outbox-252017@kernel.org>
 <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
 <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com>
 <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 08.12.26 11:27, Mateusz Sikora wrote:

> Both would do the three passes. usb_kill_urbs() unblocks the urbs at
> the end, while usb_poison_urbs() leaves them blocked until
> usb_unpoison_urb(), as usb_poison_urb() does. v3 would add them in a
> first patch and use them in usb-serial on close, suspend and
> disconnect. Would you like cdc-acm converted in the same series, or as
> a follow-up?
Thank you,

please do the full conversion of both drivers at once. It will show the benefit
of centralization in the logs.

	Regards
		Oliver

