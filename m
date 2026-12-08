Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721601;
	b=pyBiTTg7dvw2HtrrWApOE3PhGtfzuREnoaVAlxgun3BBpapcwarfarSW7KaEnCDpKYzV
	 4XfLFKz/dqfq6ovjV5BPnLwLBCdDqEy78X4b1I4E3Z1PTrhu6u668bEhr2BFV1GeN7l9U
	 mOP9zHM1mO4VioxyYcFxM0CEysx5RHQxBb3R5e9dJ/A0TYU7fQIy7jVUrmujahjzqI/PY
	 EpF+0qYxRVn/KhloWdT72wp7LOEjAn4R7hPZe3qUrGl2W++gCI+aE6luCBVs52xEWH/e5
	 oniwBdNCXxQYSD9oqzYduOT8tEVoi1NgWR8LxsaVORcjXOeYY4uncMnfc2WgQyusDrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721601;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fnFCSssVmvrstJu8DoFbt3WXBV92fMIJHLu7dWKNQ9o=;
	b=cnDybYb6v6KcFdHnsV1TBZE3iuimhGXS7jxHP+5WDxkTHfrPX/PXXqDwH6v+Sp/QO+b/
	 LsEMT66WDw9Th2zRzJMW4wh+L6kb3qBljHWE9PS7UQXn0pY4Yt7iuKLN26YYr2ltM8jiB
	 BikQNmBYWykgrftzg+WTCf8IpNdgDNiRFzs/TOhkQKf3u/9uwgVKl7PcxJUERd0IRmYa3
	 jZtAi5QcBR9C8MRJuijBNASkaBaRe9/2Nw9hgMAc5vSjvYqYyCwDe4mVGmfdZptVydx/+
	 RjqeANLzHdLdtqWxlco/Fw5pK82vuNKkiqsXWKHjUpWE15fUCHiJe0HC79F3U3A22VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=daDAnLfF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nkMRrz9D;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78157606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 09:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78157606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=daDAnLfF;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nkMRrz9D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796721599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fnFCSssVmvrstJu8DoFbt3WXBV92fMIJHLu7dWKNQ9o=;
	b=daDAnLfFRaG2MXzCXnbTByY5vjwYwNFmsUeiBTlUdXysneIFLEl7JLGI8I19HlTQYBc1or
	fUXGKTZ1llmDeb8Y1rLcIsYFOztfNmAUSCsOuWj8KcHTmapqoNkNeFbUrTQdq6I2qEYG+1
	sxwqlcWaj+KP+PPDuf8WFl9kbaV/XNQ=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-668-_WrgawhfPiKUb6qILYa5Bw-1; Tue, 8 Dec 2026 09:19:57 +0000
X-MC-Unique: _WrgawhfPiKUb6qILYa5Bw-1
X-Mimecast-MFC-AGG-ID: _WrgawhfPiKUb6qILYa5Bw_1796721596
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so38449725e9.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 01:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796721596; x=1797326396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnFCSssVmvrstJu8DoFbt3WXBV92fMIJHLu7dWKNQ9o=;
        b=nkMRrz9D+gizRjZ6Q906gTBvNk8Kyl3AQjLemaJJqmIjKISw5h/z1FrGq3mt6jFG1m
         gbKjiTt8LjxasoBFOqAV5eVQOSNwteg0OwygnDGJGuALW6fQZ6MrruF+PaqPI/bBZf1v
         CvezPs6uvESih/kDBKDYDev6iLSrePy2LuviUXt2Eu0BnJb7w0ai5cJy09MLeOM6FYnH
         E3DFAdQ2cm8dzw3ythGMzCQXoFEzupuENTAipzwaMayfnEZajGuEvyoAT4gXXOSlKPjl
         jJJ6P2SimLx+NyL6wgHBlQxcV1KGcm4eaAEZYoSX3b819soRzi28ztvzmiHM4+/Qx4Ep
         5kBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721596; x=1797326396;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnFCSssVmvrstJu8DoFbt3WXBV92fMIJHLu7dWKNQ9o=;
        b=vueL02TT9KcRykrI/GIigM5vvP0qebz8q51SJkk6xJ9JWQFov6ordc2z8SKfv6ln5b
         /DmprwRKPvFVkqG//N8vPnGGEp+7uIozNiY8SXBqOfMLJZvKryWhBUAbaKRbiYRLgkba
         aQ18uE7K7kDGVN2UjhGVdD8K8351dI6ydJL9k2iZOUd1yilQGGAEvwJvhHnxTBsui6R9
         7e2iuKyMq9ZXEW6iBOltRXwUIS3fjKXFl19WyZ3Fy1wK0o15iAscm0nmSuP0Rzm3Rgvn
         uYS8lLKWHMR1sFXBLttTLDzMqvycJosAgUQ6aJm/vv77uROmZngsJATXQbxkhO/G4TWm
         QRow==
X-Gm-Message-State: APuU4Z9x0pNNn4CKoAFnN/q9IM5odbhlPXb9bU9OdwEF4oVsuSKg7lL7
	0ltN6VCTKhzddqX3nJOQvDtJLNx+SZ87Ka8EcrgP2o4GriGZOVw/1OJaLlgTCeJB4ZKnct2N4+F
	Z3PqvUqvX4/7qSg7DSXODC0Qn9WaB6qP49aOD7zEBpxgf8YjSvPB0DW8Q8FgDTg==
X-Gm-Gg: AZFdTZeHl/BKxDHRYZyTqhThEtZyokEgGwHl7bGLRvIRxXMAzqvJEZL/FZqYMTnGNlJ
	/VxGRJibzrs3FMc19VyhTE+lepkXzQvx/3qQrq2SrP/fBQMpyNq12Bn5JZv/FYXCRYE9q171vkj
	oaGuQ8Ze32wHzP3rUph1QTHFatTU7n5WYsZN78mMpI+QaxWnxkyRqAO4+BukOFRZvCJVCzz0EaJ
	TrqtKhdLFh36UghzQJ1tHHFiNt1K3Wc7C5no2EaiEdSHvSe/JWEohBZgdnVAn/BNsd5vxriAqlI
	s+xISGUEuve1hDxtIflQXDK9Rxfbwiba2nmoSCnXsFiFzUdNvHdw9pGWFAqieeinhqK5Qgv5eUS
	oiO7YfuWvnQxBzD3S120PQMGzTRdv8kmdwUQ28KRE8uY8OVJjc/b0jmZS4KUsR+Xb0vvLOcKokO
	UhdZaTpCxpE8t1dp+TSnf8JanhjPuhm5l40foRXzn3Zuw=
X-Received: by 2002:a05:600c:502b:b0:4ac:aae6:6401 with SMTP id 5b1f17b1804b1-4bbeb879cbemr257922125e9.12.1796721596257;
        Tue, 08 Dec 2026 01:19:56 -0800 (PST)
X-Received: by 2002:a05:600c:502b:b0:4ac:aae6:6401 with SMTP id 5b1f17b1804b1-4bbeb879cbemr257921595e9.12.1796721595809;
        Tue, 08 Dec 2026 01:19:55 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm62726705e9.6.2026.12.08.01.19.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:19:55 -0800 (PST)
Message-ID: <cf7063c1-2073-4768-bf4b-d169a406b7d5@redhat.com>
Date: Tue, 8 Dec 2026 10:19:54 +0100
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
Subject: Re: [PATCH net] r8152: do not (un)register the PM notifier under RTNL
To: Hsin-Te Yuan <yuanhsinte@chromium.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, hayeswang <hayeswang@realtek.com>
Cc: linux-usb@vger.kernel.org, netdev@vger.kernel.org,
 Hsin-Te Yuan <yuanhsinte@google.com>
References: <20261123-r8152-pm-notifier-rtnl-v1-1-31e011a2ee51@google.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261123-r8152-pm-notifier-rtnl-v1-1-31e011a2ee51@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/26 13:29, Hsin-Te Yuan wrote:
> If an r8152 Ethernet adapter is plugged or unplugged as a device goes to
> sleep, the suspend attempt and every task waiting on RTNL can deadlock,
> leaving the device unable to wake up.
> 
> In commit 5ee3c60c8d3b ("r8152: fix the wake event"),
> register_pm_notifier() and unregister_pm_notifier() were added to
> rtl8152_open() and rtl8152_close(), the .ndo_open and .ndo_stop handlers,
> which run under RTNL and take the PM notifier chain rwsem
> (pm_chain_head.rwsem) for writing. During suspend or hibernation, the PM
> core holds that rwsem for reading while calling wg_pm_notification()
> (registered in wg_device_init()), which takes rtnl_lock() unless
> CONFIG_PM_AUTOSLEEP or CONFIG_PM_USERSPACE_AUTOSLEEP is enabled:
> 
>    Task A (open or close)            Task B (suspend or hibernate)
>    rtnl_lock()                       down_read(&pm_chain_head.rwsem)
>    rtl8152_open() / rtl8152_close()  wg_pm_notification()
>      (un)register_pm_notifier()        rtnl_lock()
>        down_write(&pm_chain_head.rwsem)
> 
> Register the notifier in rtl8152_probe_once(), and unregister it in
> rtl8152_disconnect() and in the probe error path, outside RTNL.
> 
> Set PM_NOTIFIER_AUTOPM_HELD when rtl_notifier() acquires a runtime PM
> reference, and drop the reference at the post event or right after
> unregister_pm_notifier() only if that flag was set. Otherwise an adapter
> probed or removed between the prepare and post events would drop a
> reference it never took or never drop one it took. System suspend now
> also resumes an autosuspended adapter whose interface is down, which
> rtl8152_runtime_resume() handles.
> 
> Fixes: 5ee3c60c8d3b ("r8152: fix the wake event")
> Signed-off-by: Hsin-Te Yuan <yuanhsinte@google.com>
This late into the release cycle this kind of issues are IMHO net-next
material. No need to repost, I'll apply the patch there.

/P
