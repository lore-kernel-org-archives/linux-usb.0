Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648026;
	b=W6k/BtDFHRWMV8hh6R5+3tLzQrCUeQkgvEkj6EvUBaOQxVXHqmUSTvCgWAWj1oJ8mJHC
	 ySc8CrUC+wPjNtsAfeseXQ3W0fkB302BPwLtKiyvcgQXpJIjnxgCN59+WYDoKxg2WXC9p
	 FDkrHb0ISALIfGDIe1trIGIfUT19ZZDAAiC5fGFHZvmAlv0foSvXaE0ZH4KgoBgeUnzvy
	 5o+OiN3jKNMvOj4p1hHlTb3B+Znr8cos+pxrUAu8p0w5Y+kwJ0r7cMcKalDrkfkeC8HPI
	 EQAIF8X6G1Dq+/wUfpNt2AK+FkITzKQHhY69FYQ1mUoUpW2FHO5c9GFS7ApCUwORaqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LHEfB0tuEsHuwEeww3LZg+Dd1VPqRAxjeOw+c6yeoQE=;
	b=v4O93RMnpVV24U/x90KnUn+9IEvI+S7XoKpV4WHZcm8aN78G5iH3pt09ucrkjvmtfGOM
	 CgPupS/DtqyYhkl6H1APcvWmBPJoV4IO21oAol8LEvQUhhuvXmY0RGLUUS5ni6s817AWL
	 wgOiRMIazznPwOSpks8hTUCGbLC+NFmyz7hugpACxAl/uh5aVskX9do9PSRdgKqfSsBa8
	 eZmyj4hgJcj0T06R18KWNpq2tVAdOxpnJymQ4sbcXF2/UqMvk8vsRsAQHAm0AY4uAXZRL
	 tocym62zNjzOqNuuuO4MlcMvsq14kA5V6kMXkGDM6EuWWs3/ZIn+8lWq8SL2XPynP/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cmODMCqM;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F35E606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 12:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F35E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=cmODMCqM
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb61185057so18725425e9.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 04:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796648024; x=1797252824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHEfB0tuEsHuwEeww3LZg+Dd1VPqRAxjeOw+c6yeoQE=;
        b=cmODMCqMqsmrgH/ymEIv99wrhRvc5VrWcWKBjMnkDaUs+yCUSVaE/laCZnEosf5PZ/
         2BMrO/Lqsu7VWmC01TLYI893fhoGGMuzJSib/hR+0Xzafk0LekjrghDXR/ysQRdapGZQ
         hq/mUatOFKImMo3KfWpsQrrHgHRJCLt58A0bRlggUL4EQqsBeTdhx5gJqUynuckXNFOz
         fPiXDuiQBEajnFjxTnAw7MdD1ppgtVnPouhYmkL+YDwA5Nk3PMj0KxloMgpcYLeXxKSB
         XDH4cfpIyp6ERJlir+Bcx+vzwTKcjw/OUEhZjrEsl6Wr1Q1TJ8+4YRowWG09D5TVNybx
         jCiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648024; x=1797252824;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHEfB0tuEsHuwEeww3LZg+Dd1VPqRAxjeOw+c6yeoQE=;
        b=u+kJCL5Zbu6e0Mf0LCkhNdUWnP9NdYTJiFhFYqp/RoUO0WnUeaQ3p2CE/+wNiaHDE2
         a7r2owSGZs7anH6sH4fkBjJZLN0vlmpavZBp/c9omdHiTpud4S/zLPc0rWWGH3Qu7fXY
         X0EQQSo+dBQ6FspcF82PsRRbs/1fFpgg4IZno2yz+lJ8Z9VOv3ztsQTnMbi/ovz6xc1z
         oofxi+AwAoj6/8ev5knrEkzd5/nC+zXz/ZSPAdOIU1TwYrocxh6nNF3q0gprl58rxH+b
         k8D2+HUlMwTvESIEEPCSr9oO9fyN0RRAfihP83L6PQIPdaev9xgDKYGbKglBMebE6974
         RQJA==
X-Gm-Message-State: APuU4Z/U4yVhxKjCmAMCLlcZMi0/EZzApYX7W3cJo5Gd+6vy1Or2qpkP
	vuxZi5r/S3I53bAEMa6AWIF8fXEzeo2Arl+Wp+WtIAW2IW+SDgzFnOh8qRiD4q+ryWg=
X-Gm-Gg: AZFdTZcrRaXaBprEh6z4mDbqtHiA3WO5TWuDxO/xHvQju/EUn/PGpXW0wWN6zHstfsC
	DvB2wE0G0qqavGr7qNOppYBHnvVdXktnwCmKrjqPVQExm5ZDtYuCUdtaJRqSrFX2955kF0P58ri
	Ghl35pujcTkY4DSS81JqQmEnrR/IeMzQ17nPv6v0An2ojmwiSjxbn9onGtXbNeeeQCKx5LM/OzX
	Cl9RIYX1G9UF1kdSGAAcnv73JHnZWeM1pUyCdCDCtUqDX/kn3YUIPyb8ihlhd8Sre21js0m/RdB
	7ZiEU/6sfPBGhLjY+s93ErDUWC5z13jSR8KmWg9Snq4l8MSFtwBkUuAf8aoHLWV8gKpnmD9NI0+
	k6JI8rUleUYMQMfArM6ItQlw8kCX9jWbFdOT9n6iAJxmPwWa0XOIb/6Z94AkmnjOtPUWnGLClEw
	qdwzON8mUoxUD89/2oye6c6Pl99d5zNZsh7dtWLgenABUUS7j7eRRcKAiWn9qG0sjk0ymOlZB7x
	QnzBj8BZg2FnrtsPOIu6SHpkuHTnjn91TPoXUoOReQ36busD/eVYCQdoIsYjA3fQIL+Cpwi18BK
	0SZjZEkuzRxpo0Sw9yNicHKbiL/0XEq67rAXomvOBuhn1Bl3eBA3nwlA/rNyCooNOA==
X-Received: by 2002:a05:600c:c163:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bbeb8d09d6mr236596215e9.31.1796648024648;
        Mon, 07 Dec 2026 04:53:44 -0800 (PST)
Received: from ?IPV6:2001:a61:1369:1201:ee:abc1:9291:8c40? ([2001:a61:1369:1201:ee:abc1:9291:8c40])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm670091015e9.11.2026.12.07.04.53.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:53:44 -0800 (PST)
Message-ID: <5f23730b-ae19-424a-9721-999f2b5ab50f@suse.com>
Date: Mon, 7 Dec 2026 13:53:43 +0100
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
Subject: Re: [PATCH 0/7] usb: xhci: command queueing cleanups
To: "Neronin, Niklas" <niklas.neronin@linux.intel.com>,
 mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org
References: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
 <8a699e57-f1ce-4de3-9813-66f4848231f3@suse.com>
 <9cfb3c17-1ab1-4950-b405-b6674e40a702@linux.intel.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <9cfb3c17-1ab1-4950-b405-b6674e40a702@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03.12.26 13:03, Neronin, Niklas wrote:
> 
> 
> On 02/12/2026 11.45, Oliver Neukum wrote:

>> UAS uses this in the block error handling path. What happens if
>> we reset a device with streams still active?
>>
> It is handled, the reset frees them.
> 
> uas_free_streams() ignores the return value. After a failed free,
> 'ep->streams' stays set and the xhci endpoint keeps EP_HAS_STREAMS.
> Every path that follows tears the endpoints down anyway:
> 
> Reset:
>   usb_reset_and_verify_device()
>    hub_port_reset()
>     xhci_discover_or_reset_device()
Yes, but this calls into xhci_disable_slot(), which calls
into xhci_alloc_command() with GFP_KERNEL.
That we must not do, as we can be in the block error
path. It would seem to me that a gfp_t for memory
allocations must be passed with xhci_disable_slot(),
if it can be triggered on this code path.

	Regards
		Oliver


