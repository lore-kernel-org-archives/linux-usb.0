Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733555;
	b=Jd0tAcUYJfgZOdNt2enJtmplUPec2WEn7D6QUqSiZeGknVdQF3j5XO99Qt02bMMRIVy6
	 DcJFCqyvT1wP8TWUG2lZx2BvgaMxw3E9sZTTYncRTZBtEGhNkhD1sh83u5Kox7oq1iSih
	 TzEYhZUIy8+Wlez7Oh//xYhOjIpQAlPZeAp09Y6ElOc7rS/75EWH/vo/GJP2GUJGQ6DuF
	 o+rgwaChrhLLNXDilFkGX7pgU+BbJuYC3gll1PG0qZwmKT1vX8QwhEq12t7QatT4vxtp0
	 kOQp+v6OvENaSq17V0d6fGiAAHC6Rt2b8c+WqL9UN5GtqWEoTVY7n9styUK3iZFQClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=tGPba6crhAfEA2nDMMVl9g5mItpZKQXTAYNpfTm1gJw=;
	b=QEKKZ7u9zHwWqZK4/MW5oLEbKTLTiDWKGAV2t1BrjAqmm+Jk2wW/EejKxT405W5GLRWK
	 6NnEVNtV1PLMQMc7z+uJUVHPwteE7BIgHuw2MGHRRIsbM4GzuO5cJGlae9WKuycSmYcPk
	 qLO+aoJwrFYGeq83SrUbxxs+3Mxr/f/2Fe+cTKE5BeTknWf7XqtiMyVvIG4n703oHjNxJ
	 q7f4JS3UKx9B40iqa1t75SNzOCXsYBwCFF3ec1ODd+U8s8d2JPvdSKKDecKlsGDiHE7W6
	 2JLFin5tBEXjiQkH2Nf1mgL3uAjtyE59JXn9mqaWDTHzTE6kwZD2pb7J43cL2OK/ifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VCayDf54;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBB8606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 12:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VCayDf54
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so30938105e9.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 04:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796733553; x=1797338353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGPba6crhAfEA2nDMMVl9g5mItpZKQXTAYNpfTm1gJw=;
        b=VCayDf54qbsxMhw22a45+QwU5moanCD6Zzx7xAVU1M2ulqXucVxrwDF6hX/lNeLNnj
         oqKuXjDpghTwrK7KjzBFIcQiQFHvD0QCE6W1jTgIq3Kg6Q0xUIOhr9BakKkX3SNM5t3q
         ByDI5GZCF79NHWFI9sHeK/qrR6VcZuQPpVwxkn1Q+edF3Wdgb6Nnq/p+ZZ4v7imMJAX4
         dpTP4JKkd5TL9uxZt9p+GVgNAqMVuv8HUyjcQQ2BOIlPkqMONydoqGdUoOjNKsY4LW3U
         U4Xuq9fayDDBnghJeZ8YMfT97ovlcq0WapVg50luIVx2qZ9zkkE5CGoMJXyGH3LZDYM4
         AYuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733553; x=1797338353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGPba6crhAfEA2nDMMVl9g5mItpZKQXTAYNpfTm1gJw=;
        b=bPXUNJAOwEQcSsKwjb8DyjOtbsQrip7HJLLuRWTKgqnJKMEwUASFSt7KbzQNn4QcBQ
         93oKgTpjG2iJreyojF8jsWypskjsnuklHypNrzbYAhhPbNG6Ro6m7EDxxcUUUhGuuFEN
         A1fMUsc9HwJrh9HG0XiKNz4wj0Xjje274EBgiESdEVv55yKNZdav8wLlSQVqr4Zk6xYo
         77zQ7nDQX9spKv+V7x3Ng8mKbXXAqJi/UwjmWGCQtjUOmorja4uqFoPKW82H07jjZd5s
         dzei0GNdZSJ9Nob5Abr7XlaSmmZYTLIMXaaL6NxMg0p5UImnSCZEXt34fCE4i0caQ8W+
         375Q==
X-Gm-Message-State: APuU4Z+pWqSoSUe4Dh4wQfTQEVawRxNiGWvXsA2DhLxv5g4bTWg5iLSI
	HVV8BrsppkIQ6SI+jZqubYBGqAefxnko2YXRVehUacY04lk0vAB7+VE+EMyNg/T4UGU/YjnjUzG
	dWVvebQc=
X-Gm-Gg: AZFdTZe/AMOaD+yGuBLTU1gT8CPYnvdJKryGhLhgf6mJzbsrjyfErcUnYJIHpE1st6M
	YEiuIONYOVMBYjDxkj+5o9jE63T+MYQpJ5Clzgp1dj7zOLeh4yuJCQODfWxFxUfqi+GYfKREVMs
	3Y4JF2GxI/Jwn2DRO1OlUgsBpDdidj5H24+w254bElgRr8MMrlqjlUwl6xEbHdLIF9tkSS9vfd1
	DFhYhZ1bsvyGfx2hmVeiK82VKalDEPgfOOla/8eBixnLpWYd32nIVvTEn/sWZ/N3qCI5IDZzpB2
	uZoR0HsiVTrCdOdFeCq1Fmkz3vePHGJtS1YysisR9NbaoERiTZtIe0HJ0Bj1odIccTgt2QFiFIt
	Y2BisjqGVDMH45eMbhdX6L25nDF4vubFGrtB3LB1Vay59aAc9RuWbvsvPOTP+jcNTS/fFgWJL4d
	h6lZZfNGFFYWJz/eNHBLfhYfB7tFCnEmekF/qQ9Ny7gyk0728rxy+f+10TGON0DeX0ebW4rWEdy
	/zdhvrcyrNE0Np2N4jBEI8jLiljN5sOCKAY7Om3rvt+L+p9sCUi1HBfeR62mFwzbtp094TU0Axy
	JcRrWiboHWI6IPZUsZQZgxoSjDzt4WcvzWUO6jLWTlRJnu4rnqd2d/LtKebTxmoEWYGk
X-Received: by 2002:a05:600c:840d:b0:4a1:fbd2:f689 with SMTP id 5b1f17b1804b1-4bbeb8bc0f2mr328063685e9.7.1796733553451;
        Tue, 08 Dec 2026 04:39:13 -0800 (PST)
Received: from ?IPV6:2001:a61:137e:e901:6a99:fef6:17d:44ba? ([2001:a61:137e:e901:6a99:fef6:17d:44ba])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bae488sm83035615e9.4.2026.12.08.04.39.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 04:39:13 -0800 (PST)
Message-ID: <e086ef80-8a0e-43af-a337-0be5c7e5919d@suse.com>
Date: Tue, 8 Dec 2026 13:39:12 +0100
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
 Oliver Neukum <oneukum@suse.com>, mathias.nyman@linux.intel.com
Cc: linux-usb@vger.kernel.org
References: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
 <8a699e57-f1ce-4de3-9813-66f4848231f3@suse.com>
 <9cfb3c17-1ab1-4950-b405-b6674e40a702@linux.intel.com>
 <5f23730b-ae19-424a-9721-999f2b5ab50f@suse.com>
 <2b930f8b-461d-4c0d-9c02-d626f8e00beb@linux.intel.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <2b930f8b-461d-4c0d-9c02-d626f8e00beb@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 08.12.26 12:52, Neronin, Niklas wrote:

> usb_reset_and_verify_device() is called between memalloc_noio_save()
> and memalloc_noio_restore(). As I understand it, that makes every

AFAICT it is called thus from usb_reset_device(), but
not from finish_port_resume()

> allocation implicitly NOIO, including the GFP_KERNEL ones in
> xhci_disable_slot() and xhci_alloc_dev().

There is a further subtlety here. If we look at usb_reset_device():

         noio_flag = memalloc_noio_save();

         /* Prevent autosuspend during the reset */
         usb_autoresume_device(udev);

This is problematic. usb_autoresume_device() usually does
the work itself. But you cannot depend on that. If a power
transition is under way, it will block on that transition.
That, however, runs in the context of another thread with
its own memio flag.

	Regards
		Oliver


