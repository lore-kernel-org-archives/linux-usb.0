Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816372;
	b=tzu3bkQR/THYoJ+Sxv3N+50VfHvhxo1yOiqBC1ISh7Bq8IzNR59nybWslmz5+gKjRQpS
	 BJ2xjT7GU62PyNy28T4or3O1a9OWnP7zaaHZl8K5bNCZPrRRdlq5TigQc/rsEfi1PelSx
	 1xVQK6gZ9vAix6EsTNLcWMu21Jmo2QEkcgQmPbxdCtONt68guT6Iq3qPv8/wcMh5WGQ8n
	 0/MG27V/uO5FEItROD7BfgT8IVgBpS9mMqfIrwbiDA1EVItHlhz6WEgWqhXjI1js+VstW
	 h8PupL3jA+unlImlBYESmzitr6n45efPpBb2DDMPR+7dcbpXPZu00kW9/k0Wus+zwkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IaoIvE6CL/PCWb/pbPThtYDA6gPJvURKx1aahp1sKkQ=;
	b=unN7fBriG7AdV4DAuOf671W+EjiayQH1RuqElDZVAm2Fj/bxI3e0/5TrRD6rHmiu9P6f
	 W1aNl/09sNeW18+s66yu+11bZbR+225F/BcQg3fDwfDxuDo0Yd9fU0d6+AUkvsAWePznQ
	 hz72KbZRsj9gXLoqRnIDsCCHA2zLwPIolcXPv1Yt/VX/vg7GjomfBmaIP0SVoiVaTG6Nq
	 3UYTPaJKo94GLimY5NMoBoANv1aL8b99sZx07zGOf/rT0AaETnFxhPI69MSebbrBbXlZR
	 VQ/q6Fyc0Ew+XSJZM/Dr8U+41lHa0lAJvX41nQ8HeHv7fVJrp7a8TMxY9YMU7bDgouw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FQn13cQf;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEFC606A31D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 11:39:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FQn13cQf
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so3501665e9.1
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 03:39:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796816371; x=1797421171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IaoIvE6CL/PCWb/pbPThtYDA6gPJvURKx1aahp1sKkQ=;
        b=FQn13cQfitH1dhpZsP0q0+rS6Th1RDzm1rQ7r++TaDUlKhjWL0VRCoXdcD2s5vQX8G
         +yrjZa2p4RE3DC3vhgOc7OXYPpZQq9vOBLi+WgNu0qlavEzlTozd1jiz3Iy++CC1JPLe
         YY4ueqNMo8BWpgcwJqcsmczDKbBy9wtaeeA/IcpJY8PCwWSb78vD334MYVwcUTXS7lGy
         g3xFi7Q80NsDMrRbCn+LS0ph6jpq0IUCoF4JfTxD2CReUcYNTxP0x8SoM/MDDQ03uc+R
         /RA7aR0t7tT2WvCPBt9OoZO4Vze0FLxg4AoR4zNYwruTOMT5Y4wE8cJLI3zQUvhsF70a
         dF0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816371; x=1797421171;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IaoIvE6CL/PCWb/pbPThtYDA6gPJvURKx1aahp1sKkQ=;
        b=dwQjlkoW4m2VRqocgE5CtsRinna4kWfjt6+5rB/Wa9Exi61DvC8SX+F3V0RqUf7l4W
         ot5a4SyUbN54yq0fft9rOLNSKtTaO7bDeo8stEi/EFH0Cz1isy5zXXmJvWKCROedpJho
         pTH5/0rYEh8TwJJO3P5Mv6HmmeMFwrbNnNoFDqLhVG3lxCnXX2XaSIeUMM3S6e6AdEC9
         4LI6TNOV3uB1Aj3s9U140HDd3mVG3MKglvd3lbq+V6LZ2raQuvoNxVRoOA++5DOmVs3v
         XHeq73dGug0Aio7LTQrxi+sf2GbbrzgHFS8MMnakm9iGT1Goh3S9VCo/6k25akPkhIBB
         OMbg==
X-Forwarded-Encrypted: i=1; AL+hErE8camHpti+uPG4heMCUP2o7F3g0gg9e2VsU67VGmCCjAg0G/7t1IT0Bv2AlN7faUSzdErpvH7fOa0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yNkHwA+oLpQtLIhq64vSl5pA5paDsLUnmvq3k2mI5xJuy51Fv
	AcYK8qUnhx1ZR2ltnmqzBnwGRUqu2quLAdVQBLnv1HoqShHlM3td2DRazZCozpwygyU=
X-Gm-Gg: AZFdTZcUiUJpWQUTI9in69KmTqHxGcZAmtomu3IUfckt2j+5YIW2Ivn/PxhcFioDhA1
	/WRkAZ6EGpIrcUP1WfaYUHwT1oic85+kOjripQ8RUvR2cS5eNx4JDph0dMwRSWfmBg4a5AvOv/V
	Ds7yfgfqjA/jACL0gQQ+nUK+L+0mngHL4Y/0YzRTiv3kQRjYFQZlb4cRLotpkhOD8VF960fG1Xq
	vYE/EMRklH/pxwULfZkludy70LxfvuKtir6biPM5X3Ivdjp3wBDrZ72cp/co+DblHBBTMZvgOLF
	cKZ5pEBlgyy0YOBEXoBqoKoxc3pYseGI4Yiu0C7wR+T2A9ruoTh9I11bkgWlSFkWLlSXuMFRq+N
	FJl15jHH3lgmlLN/vjbE9x5alOAGg8eyhzzS1GdVg0thywi49nnMsRs6u4WeT/+6nlG+HTe9Wfk
	Yuo3DEucW917uC/fMrgR/Yt0h9aGxFDYxe+VGsjml5m4PLBx2awNwyqmfxqUwtaEgEmZlUq1vQp
	NC4d/N+2TTSVlGMOz3kofY/aoZMKG7s6O5v7H8A1p6c6OKodr7iumSaYM0aSvUBKMQ7w8hNDyMt
	kRCCDOlKYxGPh+08Hta8W0oRUD2nsR+9fwE3n2SglC76pa8QhVUnazVPuc8/KmnxuzuVwm4=
X-Received: by 2002:a05:600c:3489:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bc0ecc557dmr39271345e9.2.1796816370731;
        Wed, 09 Dec 2026 03:39:30 -0800 (PST)
Received: from ?IPV6:2001:a61:1390:4f01:37b7:f55f:9186:f9dd? ([2001:a61:1390:4f01:37b7:f55f:9186:f9dd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm5669273f8f.42.2026.12.09.03.39.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:39:30 -0800 (PST)
Message-ID: <a784585a-c166-4c52-b934-d39315d94ab1@suse.com>
Date: Wed, 9 Dec 2026 12:39:29 +0100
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
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
To: Mateusz Sikora <ms1qaz@gmail.com>, Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org,
 Alan Stern <stern@rowland.harvard.edu>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com> <sashiko-outbox-257026@kernel.org>
 <6ab68394-1e32-43ed-9121-627525ba0584@suse.com>
 <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAJVRaEX+4MJqAnQfQo3ketdUtaPvSSMXWo5MaEnWMHAPOjD2dQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09.12.26 12:02, Mateusz Sikora wrote:
> On Wed, Dec 09, 2026 at 11:33:47AM +0100, Oliver Neukum wrote:
>> On 08.12.26 17:28, sashiko-bot@kernel.org wrote:
>>> Does calling usb_kill_urb() here repeat the blocking, memory barrier, and
>>> usb_hcd_unlink_urb() work already done by the first two loops?
>>
>> Yes, but it also waits for the completion handlers to finish. Hence it
>> cannot be left out.
> 
> The wait on use_count covers that as well: __usb_hcd_giveback_urb()
> decrements use_count only after urb->complete() has returned, which is
> what usb_kill_urb() relies on too.

Exactly.

> The helper is in drivers/usb/core/urb.c, next to usb_kill_urb(), which
> waits in the same way, so no driver would touch use_count. But the
> second unlink only costs a lock round trip per urb when stopping them,
> so I'm happy to keep usb_kill_urb() there if you prefer.
Well, we have a helper for an aggregate operation. That should
not rely on interna. Now, you could write a helper for that wait as well.
In fact, probably you should. If we centralize an operation, it should
be as good as we can make it.

	Regards
		Oliver

