Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342723;
	b=DS9XkP2BUex+8TygckAfhOzENlNVqYkGzXwhmrko3S+iiJSUYMel459n2EGodyTHgdkZ
	 +dNASIqoMLrz7qRYxru69yUvqSTxJw+O4V51VYlFkNZKgtS27We21X+vvvVXDcpHHEmix
	 xZpRTiiS90OMJ82LF7RRiy5fz/DjmS3BPiWVRGpUY/Mi3vA7D6lLJiwOX9elugSBQtYSZ
	 QJIfr9XrGUFOyD3UKMWL/kjXzOjyUpOqwz2XFMOlwUOfPsLGg85FQaG4PO0aQEWsW/WUP
	 GYbC7pkku9uDB0wk54udLRI+VCbF87vA15XKyAN++pR0PAfges7OKmkyH4Jr97z7k0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0egsV8WH1reC8m6S5kRf9/cRP815h3M1/KSwR/OQ518=;
	b=seXqnSlSndE3sGPsM3rqIHOv5Rw75+gcNtPvu5cvw79qYmM+zuP4rNSal0+DBrF+YmAJ
	 Am3+VP3RUrYVD+CVsXqM0VgHAeoGCrdV/8k9hTw2X9uJOX/ZRD0QXLZsTzn0v0QSjsUgj
	 St8ehq4Lo+XRtm+quEPyqJ8tJMXeQ6M/9vSFds8MdMqC0yD8Su83chCMlRAV4Mv8+a8WJ
	 7NDPcMugg7q+OXGZlR9xHXVrQE9M6hRTJzDAKDCL04cVjDuJWooNlNXN+DT1BaU4Ul5HT
	 AYRejwXsZvHdvP9arOnP71xBQg8sTalUKN3B5lRiLFHH7WZtgpbSbWF4T/yHoJBuK/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RQFOlIEf;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAED606A338
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAED606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RQFOlIEf
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so668835f8f.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 05:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797342721; x=1797947521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0egsV8WH1reC8m6S5kRf9/cRP815h3M1/KSwR/OQ518=;
        b=RQFOlIEf73PkqrNuPfiz9diEAmzrVf79PrfEr1BXIUo6nXoji6NVyJyE0jXtnr+jTK
         H/9vSv9oFRccuhox1ZJpQ39nYWrMsiCRc+bRgHwqdcwwBumJ9+3ifO3OWmQTt77hYVpc
         SS4bTM3BrCRFOf4jNlSnNqv3D0yYqc9pb+b/ossGZcnEsTbRM+TlS+/uPXYXaTY57QAW
         FqLbBetTWkcpftGpfxtLUkTJfakqlUtHvTtaMyb/xy0Z76jP0Z73w+9i8DljyW6nK3EJ
         W2sb2Nl3SmAhVNV9AaCo7e8TURQ7nOYE++QC/zKRi5orlDPDAqsvu/HExNrspsDbqC4r
         5I3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342721; x=1797947521;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0egsV8WH1reC8m6S5kRf9/cRP815h3M1/KSwR/OQ518=;
        b=IMkSW49tI9EVd8mUhyTvyBpbg1LxAPVbZqmgtP+XJxW5wnv3ThF2Sw9Ap/GIr1tWR3
         HV0KB/594kernqqC5yCiP4U5PK3tAHNt4ptIk51JQZOts2+34z9eJcV5jolz+ZcuJoWM
         CxBkisN9KxFafp43o8pP5erC8n9ePdk57Owe0QNgL00oRU2xePjkofY/7b7d+Vg8ssra
         JvCyZiR3YNY1fDmPboSN2qvoBOOMhOV5HWFvLKmeNo1nuy378O9wx7iuSBNX8CZ7850/
         Gr5m9dtmcrPpdnW9kwEpd3xrwg+R5Mcv747IqoeeDRGrVswhN+JxP4u7KUYJsCDEzHaG
         1ypg==
X-Forwarded-Encrypted: i=1; AL+hErH+89MLr/7KZZO9Mhot1rTmxxzWOiUi9E6As+qS1hATf+tru90RqOSem48cq4KhdPnAezAlDEVdMA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzHzokkzRmjjzUezRuBoMyTrVhi1dVJQKRVcnfMtuSVMha4IcP
	STAoJF4R8fE3Z7qF3ykaR7xGvwpS41gkugxbvN/Hg3/ra6yy6aPb6n6QNu6h8dHsZ1c=
X-Gm-Gg: AZFdTZdJl5gFWxI9k8Rc/G/KRJdp8w0VjwuTkBJOWAVzayKPHgvgvkTzI4nJUmq5Rg9
	uoe1Oy/Q/q2zEROLhdM2wUcbe33rjpd7PeUWHaqAjc2dCJPUL2r0ahxMXxogdEFFbvHRsjVip/l
	VG1kagzQU5Ou5iySrLBK71HBG5LL1IqWR7NlHYemxz+9OYSg26Ihm3UX9uTllPSNu8G7Yfo7Wbg
	ZOMAWgjGNf3kGCTv30Ker53/MNYOo1GhJMbV/n7s6p4jCykLxhmiXhv0wMtdKR05MsJwdtC/q+X
	Jj9PbmW/0S0eVWZNtpY8fLmN8keh0kURkbfG32wXUtCMaTjC8UI9XKEmItlm1j0Fy5yvADitvkX
	fbxyzQMiR2CWgCCpsvLefu1qE+5SFOCbjp3vZzfeI41IzWmVY4/1g6YaXixC2u3qxTSjrTj71Gm
	PkquEt5iRNOzw8B8Sr40ZGW1sHVdd5nvCWlXk7ZO+Z5O/NjEXJj408aH7B/rwiuaD7Swc05hzRA
	ctgfq77f4p5O+wUvBMUuXMBbXjXQJ6dWzwhPlOJUUcECGYS4QXxewxH5UWoeyOs3M3eLIoQQbb+
	R9bKBJxtBPi4dc/n6qVs6o7t0AWWvN3b5HO675vqs30mYj3kE38WZMTTL7mjZuh4Gv9b+Q==
X-Received: by 2002:a05:6000:4383:b0:4e4:b28e:f16e with SMTP id ffacd0b85a97d-4e924e3f1bdmr4759529f8f.43.1797342721063;
        Tue, 15 Dec 2026 05:52:01 -0800 (PST)
Received: from ?IPV6:2001:a61:13e1:c401:a828:8c66:1cc:dd18? ([2001:a61:13e1:c401:a828:8c66:1cc:dd18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc6f7bsm3514002f8f.39.2026.12.15.05.52.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:52:00 -0800 (PST)
Message-ID: <181fb8cf-25bb-450b-90fb-5ed797b24c5d@suse.com>
Date: Tue, 15 Dec 2026 14:52:00 +0100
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
Subject: Re: [PATCH v2] usb: cdc-wdm: fix double submission of URB
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Timo Joannin <timo.joannin@gmail.com>, =?UTF-8?Q?Bj=C3=B8rn_Mork?=
 <bjorn@mork.no>, Greg Suarez <gpsuarez2512@gmail.com>,
 Gui-Dong Han <hanguidong02@gmail.com>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
References: <20261203121557.249197-1-timo.joannin@gmail.com>
 <adee423b-adf8-40e0-8eb4-aa09eaf79a39@suse.com>
 <2026121152-lullaby-barometer-610f@gregkh>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <2026121152-lullaby-barometer-610f@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11.12.26 16:00, Greg Kroah-Hartman wrote:
> On Mon, Dec 07, 2026 at 12:46:29PM +0100, Oliver Neukum wrote:
>>
>>
>> On 03.12.26 13:15, Timo Joannin wrote:
>>> Syzbot found a bug where "URB submitted while active".
>>> This is because service_outstanding_interrupt() doesn't check whether
>>> WDM_RESPONDING is already set and allows it to resubmit an already
>>> active URB triggering the warning.
>>>
>>> An earlier attempt to check responding in service_outstanding_interrupt()
>>> was reverted in commit 1607830dadee
>>> ("Revert "usb: cdc-wdm: close race between read and workqueue""),
>>> because wdm_int_callback() left WDM_RESPONDING stuck at 1
>>> and service_outstanding_interrupt() decremented desc->resp_count
>>> before checking the bit
>>>
>>> In wdm_int_callback check the desc->resp_count before setting
>>> the WDM_RESPONDING bit so that when desc->resp_count >= 1,
>>> we leave WDM_RESPONDING unchanged.
>>> In service_outstanding_interrupt() bail if WDM_RESPONDING is set
>>> before decrementing desc->resp_count.
>>>
>>> Reported-by: syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
>>> Closes: https://syzkaller.appspot.com/bug?extid=eb8f169da355a394fe04
>>> Fixes: 73e06865ead1 ("USB: cdc-wdm: support back-to-back USB_CDC_NOTIFY_RESPONSE_AVAILABLE notifications")
>>> Signed-off-by: Timo Joannin <timo.joannin@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
> 
> Oliver, this means your ack will never be picked up by our tools, so be
> careful...

Sorry,

I am not sure what happened here.

	Regards
		Oliver


