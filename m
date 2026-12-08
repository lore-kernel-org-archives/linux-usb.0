Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765509;
	b=rysx6G0liXJ1p1SUEhp6SKXaRoNfVR2mA7VqFBxEaF2D+YkqMiisNtpbsFgCpLApTf5B
	 JVdnfFRSNltEVPTN85kvRj05Ohyuv1F04n3rctHSRDvkztI3pZ8eqJf6a2U7KaVody/TL
	 2KvET0QevJ6x6heoPiwfdUG0iHzhtGnyjSSwo47TaRs8RGPVeYspLymCTaasNFLSWlpsY
	 fjaZyQdfNZouzEXQe2EZKUK+5KB1YuCKhbAOUcw+uleGzvnL6uGIY2dsjIwXOxUWauv83
	 AeARwjQQpO6IZcsNZN2q9LRBEVdInVLl2YkM0EqqYJWLuaU9//f7hnmFk8DF6YA7CnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xQAjv4btW/V9f5X59hf45lXMpQKzCSs9dNyXPJT1rFg=;
	b=NX4ip0Re/apF+HY3MMD1O3MQDttyEqXpJChBxQMh34smh9oZ4q8K+tKcx/WpyhGW6LbD
	 GffN4KPFqW6iH77jEGf9YL8Ved6Bw+2O6Tsw6tkkTNsQBEEMahBWFcJLpVLm7oWqU45i0
	 QRGtjlB5fWwxSqYG2c9NE64h9aPxMctqasUt53fyTg/imF4LPIOWmhfa1ZKGEXbH+WR6L
	 QkKozzG3bEw/v/M5VAq+8m71pQAP2V9zk6V3blNLYb4drSj4pjz1moHD/lEBzDQWDFFvv
	 Qa7jDuYnGN25NSWW2JIc294r6eQ5XmjCr92XeX60SIz45gaELrhRcCSMtUKyB7nYsow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=JMbDxoA5;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C28606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 21:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=JMbDxoA5
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4b190cdc9feso147195b6e.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 13:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796765507; x=1797370307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xQAjv4btW/V9f5X59hf45lXMpQKzCSs9dNyXPJT1rFg=;
        b=JMbDxoA5VY/ueRUTP9hWSDQyo4MNV+YWJKjGQ9fMdIcFVTK+Hihx/niZQQQHae216K
         EtoUhYicxX81ZAp8pdsyiPGWZkyy5lB86KXV1XlZRbAP16eFdiU++3RvtRYgeBntBiXY
         9aZTkrpkP0eyTOMWmG+dl76PeyHZjnO4z3nAU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765507; x=1797370307;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xQAjv4btW/V9f5X59hf45lXMpQKzCSs9dNyXPJT1rFg=;
        b=qC1sYokKwe2Vlxl/zc0XVTxO7/XIdAfE+KNTkikHNjGvEKg3Xx7TNwf4a03MZWUwtg
         KD478uGeGhkBgQ/cLTU93zKOxwJoP7I/B5ESF/iv+N1o6CTeGIPeZzwkUA8FJuw8InDo
         O8/hn6mtdYG7kZLNrNeuYjepKXgPB3tIK/o87Bmp2LsfCOu4t4oTcOOu0UxhDzoZco2+
         6UqSy7RdCTDjCeR24IWRKe4Xwowd/wAwkX1fcWGmmLdRqvNe+RrAzvr5fFtgbexhyOTt
         uV6LMS83rxBQo65Kw2zNp9qP6JHJISs5k9l2qxG0QkntHYFH1pQEpasHYmytWd2oCSXk
         4kVw==
X-Forwarded-Encrypted: i=1; AL+hErGuSfplmfyn15Hw/dy4fIi+fF4OI/SqFaOW8rzLwjdKllPGDPGWkqucHKXVotgqxSWpUyPCijnKX3M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/roitAjnnzjdxFET+LX2ZIJJpIEfbMYmOsAAeLrtpK0qOK/VO7
	ePZ3KWuFHiac95BCWfc2pCsBD7436h7oMzeyr0zyC2OMhdIbIYqkHWIk9mSnF0a3ebd3ziCLy6U
	a6ebIEY4=
X-Gm-Gg: AZFdTZfURlVQ/EVbxzWPcp10SVyX87Hg/jejJIlj0F7Mz9NcWdutqoiT2mP3ibPstr3
	1n33d9BJQcI6EQZf9FSEZNtyFZX5VTPIslhyE0ywSrzHrWj8s3gzxRfmQj1DRF8sktDDZjrD5gc
	dct4ZmZnKTAUER3Qu0r7ywlB6OzMLn4KasnyYupdtvO8jG6ZO+FNLr2P6GKVfFAoIOBP8kD1+Ce
	HRfrKN9C+9eIloN1rG6PCDB1Ge+2X/sYQMpTXX5okoQaW82Ewb+qwzTOMUI5Efs7DyU4UY2uTaQ
	4VGuWdvY8s5B53T+oVFXQZ6Cr1MEpr4at4WTOGKiKcCcBRJz/cSuhiDPfXSEbIw8zYkkHJAvJ73
	np21BflOMzufD4XAlZx2AoqWwz+IQ9mrtKoltRlDqJ75ktCql7DQiBl6osNtdigeT9D2oUx6QcH
	SIPvFzhkxL8IEudDy9/MHWnh40RKBij4z52NATPkZdYRZdolrE4WojB2lLTrKuSzmD+wEqSz0X3
	Uw/89WpmyxOk/x9fMB9wTknY+JppKFeNdI4i4CBtRJuAnggY8eH4RhYYBwMO0whkNirK9Pm4x9z
	MTDLb15iT74rKmXTXgjIQHojDWCeHH6IMlhL
X-Received: by 2002:a05:6808:3c47:b0:574:6f37:6727 with SMTP id 5614622812f47-57f93b4bcd0mr666627b6e.3.1796765507025;
        Tue, 08 Dec 2026 13:31:47 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960542desm257143b6e.9.2026.12.08.13.31.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:31:46 -0800 (PST)
Message-ID: <555db0a4-16db-49b1-a1c7-389aa1d73686@linuxfoundation.org>
Date: Tue, 8 Dec 2026 14:31:44 -0700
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
Subject: Re: [PATCH v4] usbip: vhci_hcd: time out unanswered unlink requests
To: Hongyu Xie <xiehongyu1@kylinos.cn>, shuah@kernel.org,
 valentina.manea.m@gmail.com, gregkh@linuxfoundation.org
Cc: i@zenithal.me, bgmerrell@novell.com, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+b6f11035e572f08bc20f@syzkaller.appspotmail.com,
 syzbot+a7edecbf389d11a369d4@syzkaller.appspotmail.com,
 syzbot+bfa320b67fcbe2583c6f@syzkaller.appspotmail.com,
 Shuah Khan <skhan@linuxfoundation.org>
References: <179618252653.6035.16935625331395123264@kylinos.cn>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <179618252653.6035.16935625331395123264@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 20:35, Hongyu Xie wrote:
> When the TCP connection stays open, vhci_urb_dequeue() queues a
> CMD_UNLINK PDU and waits for the peer to send RET_UNLINK (or
> RET_SUBMIT) before giving the URB back.  If the peer stops replying,
> usb_kill_urb() hangs forever.  When that happens in hub_event() or
> hub_port_init(), the hub holds address0_mutex and device locks,
> wedging the rest of the USB stack (second attach, usbfs, udev).

Is peer usbip host in this case? The device needs to be detahced
from the client before another attach is possible.

Can you describe the problem in your own words and why this needs
fixing keeping usbip use-cases in mind, especially when you are
proposing substantial changes and now you are up to v4.

thanks,
-- Shuah


