Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646772;
	b=igdnMU6WyxNexL5L1Qy+pGKLs3hEaZHVlZCozoFOJ1zTy/mPfhYIRFhNsA4l6A5R4iY9
	 TGdVZ7xQC9ksFzvHFPAkGMmAB4yRnawYLd6sXsA3Bfs5/CMLoTcXORom2TE7BIlicXi+3
	 4cWzM9kwHC+Hm4woLmEeco59kEsPWWBLYy1dCyhy8QUhDapFGhAa59tQxBKfI7aKWJsdO
	 oIznuqAU3JI7ues9RnmxnJAHjmJGl5TtRT4n1Rdg2FIWIarGg68BT+PWWV6S+irEyIyHJ
	 BzXx+PCk3MKhAMx6TiTYORZy3LX2SwncmWz7xZkPx3xIrYet3Um9IDi+jlsv9bHM/og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lzSRVYvX7hRJdGEaCYvcyrKQ1GwBkl0mFpPaYtKPLFc=;
	b=OSF/wssjW/tHGUVmpB8/f67iDTBK8pU7pBwLhFp+yCWOTCowetbDXG0BkqXqLad/BCAV
	 71yrtsIF1yipWVM4q9vRYRTHy85f79iQXEwzVwhx74mVmSxt+QnBTgtiRIBlA2fjqnf+r
	 Nqq9OolxuXAtg6OCuB4DKjvXVSRB3lT6RLeL1DpMyfkyPDKl4jNorMw7GnLtHg4U9LG8e
	 t9WFWUlP/AnAEAaOePNX2KsyR9drnk7SBxF3vz6+sNDyRo5184lGBN7lQmF3L5Y7Ahdla
	 JHyZZ+6QhBb6fjMweNS15ExCZAhZEQi5gqDaqMdAC/L4s5zXRFOzG68gieSx3777Y8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Nqghf0VZ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A720606A683
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 16:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A720606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Nqghf0VZ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so48849835e9.0
        for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 08:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798646771; x=1799251571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lzSRVYvX7hRJdGEaCYvcyrKQ1GwBkl0mFpPaYtKPLFc=;
        b=Nqghf0VZjiKs+wiuP9QWHM7vzwZPpQE+tm/0x0KcgHD5t3E3pmlKR8fR36QKL0aBTG
         R/rIRIp8xgVFlG92Tw7PRri6zHMI0Rv724rMCurKH5t7GbMTIFkTJgC8kSzPNee2uqBH
         ysa76leaQK74mmaB7E3M0yczWjVTLIKPEcGWQEQZjUHmP+w9IgPX+Bh8xqbR4q+EQG1B
         mDBbdiLc0Oc1WJrbU6mq+twEBxgzrWRXsXYUbTDylmHus0h5JFxvw2s20YVjNkecQDDY
         8fX7UkohAUBe01nb4lGBTu9WzoisnXblsoA/Jcas7e9kuwQVm/Dsru51Xo+OpfGDR1py
         4HvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646771; x=1799251571;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzSRVYvX7hRJdGEaCYvcyrKQ1GwBkl0mFpPaYtKPLFc=;
        b=SkknoaZDGThfyhwuiEI2/hT13wFuPx+zAutis2X/sPZOiOEAi6+oEoNmsOVYhPRuR4
         aLei2ID2oB/cCX2F3keL20/5FehMv+pFytwP1PQBTCt7uI8hEgkRAgV7QkapzfcP7yPN
         +ZQigk9KoQ0ez1suAZRnoWHMdCwbnuFSAIqBpxCeNB+fCj1hNZnvyNC3UQQ6t/g0A0R1
         Ax1TfzAr+/6OL3ZnOIzLEa8KhExrvqyhw+1cRAI7OMvdN5Mk6iwanc7lPFANng72Fd1O
         ir+R+SUNLKDZIvW+lBG6oe7Vb8aDrsNy/MK342EMtpUlQkpZhOCRpVIbqjR3EkHI5z2T
         iqWQ==
X-Forwarded-Encrypted: i=1; AL+hErEZP/9olosvhjtmvDwIZisfgtrpJt4Yx7xlIVkJErKW43xU7+NWEoFSZs0oZZbvvfANJz+sn7CbH/s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjfKbvsrWBxha39Qev2IZhzzq6G9JsJ9+H+0/2Ohry4Zn09vma
	L9oP6QEZ1kmVG6kVMDiVu3N2DfuLVHHz4GTJVEqPUNuIZcURXtYo7ugQ0rW+qE52Ev32doyK8ru
	Q+ukB
X-Gm-Gg: AZFdTZfKm6BL4+QcD5mGWt+uKH012vmlvSzcdc+PB9wqDpBfv1IPDAZgHh7LJ4pKsxy
	gi3hcKE4fZ1GD/MgKlbY7KXN7x6Isa6Wny1DfQWKqR/qZ1GPI7BITUW7gfx1cNHM+OtldZD7sPe
	p3LrlNINBzXtRxj+rBCOlCQnhHmnK/AAZsyhUn72rx3huHmmqXaWX6dPSyyKpul/2WuiiFustMm
	m/RVkeicbsa7Nc2NNpdqdjzhTQ54QwUoDK+DCaIfS9kP09fzk5L6lFwmo+WfVeEavV6YJZ37/QS
	1s5oQ/NuGy/lPFmPA5lIP35jtXw4GNeHQjUStBAZLUKp2e/OlCo24YAuYXY4kpMdn7P7LSj5yFC
	E/CHfRs6EqTnXoqSVYo81ui1Gi7FNeNI/zOb8i1THwLgZY7goVvf9pXxpHiAr+qwVU5z4ISMVBs
	pP/0kpp8LDhzw4n68lalkktyreGn9rjcgAZ398V66vvIg9Wi0DzAiDdeik1tr8A7usE8j/qKPVR
	GpaGGNycJkR5ishUW0OezFA0HTESTkBZ+PhOkgHdUfx+fpZF5d2xlVs8+jD2TwdIFeFe5bgjZdD
	3BoFs3e0EX+UE3I3Sx7urpuZjssjdjk71YiU12oKhBhrVoT0cOwnSWo4+sKdyzHH4qaPWSbcNYT
	vzrVyP9LraOOLOR8=
X-Received: by 2002:a05:600c:8b17:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bdcf8b02camr438102755e9.21.1798646770594;
        Wed, 30 Dec 2026 08:06:10 -0800 (PST)
Received: from ?IPV6:2001:a61:13d0:5801:c7a:d8f8:a0f5:f179? ([2001:a61:13d0:5801:c7a:d8f8:a0f5:f179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1112575395e9.8.2026.12.30.08.06.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:06:10 -0800 (PST)
Message-ID: <f0e23a48-fa9a-42a6-91f0-de8b24569a68@suse.com>
Date: Wed, 30 Dec 2026 17:06:01 +0100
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
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
To: Hafidh Musyafa <j5musyaf@gmail.com>,
 Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
 stable@vger.kernel.org
References: <20261221104316.7654-1-j5musyaf@gmail.com>
 <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
 <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 22.12.26 01:57, Hafidh Musyafa wrote:
>> It's not clear why this should be solved with an unususal_devs entry,
>> given that the USB-SATA bridge works with some drives and not with
>> others.
> 
> Fair point, thanks for explaining. Since the problem only shows up with
> this particular drive, a quirk on the bridge isn't the right fix. I'll
> keep using usb-storage.quirks=13fd:3961:u locally, so please drop the
> patch.
> 
> If it would help to look into why plain READ(10) commands stall with
> this drive under UAS, I can capture a usbmon trace.
Hi,

at present we are looking at two issues

a) there are devices that cannot stand the full range of tags
being used. We have a new quirk that restricts usage to 75%

b) there seem to be firmwares out there that have a race
condition between READ_10 and TEST_UNIT_READY.
Could you test disable polling for media change?

	Regards
		Oliver

