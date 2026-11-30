Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051680;
	b=wN9lO5kZHum/qxAliWRP6FDdhLSuNjVwBeJoLLZQuFzmi/ZP6+/Z1+kaMa7FmBp7I7yq
	 PYZnlcemWUGqMKPcya9Kr/sDY3ZYbJBcL73Oe4sb9qZb8LtipoiNGTWhAjYR+vdGhwGdz
	 IjZuZqVkADgUdCb3IZr1zXbcBjdYbTjLyq6fBiF+rbJ59l4QwNy2i1CAdDFTZ+QIe3Hb9
	 iw1hj2WmbZ8C1zJ7a/izMwlwVl9yaFrcJkx/y8edHVy82rLwQKhB0cBnMZ13u5szp11mW
	 T5yz0wKpLdSGfgB4Tn2r0KrjNnyKtgVwCpNJj8Yh6HqXL4TtTsIXtPHUmygv15xZyYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NeggT3IgkXeDJxhfobXtYJ0dSg1jaB8RdTvDbAzppEs=;
	b=NPqWmEdMKe6YPzKO5WwMk2ou3dvLybohs3QZkYUkfVfI5Uqd/RSZXEA1PzY1sSrnig0C
	 DgLZdvodIE10RebzW6etOn1a6ce3tJc/GdwISHDRcmZLu2genrUecjQ6eYfZcP2UjqYBl
	 JtKIqM1dskH+wVNmWvPefyiW0Gz2W4+SzvrfMhC1uGU5ZRmzJA7BvMbauo66YlYFx4nf9
	 djbQ5CAZv734t29z7rLdJtwDVwE3sZLag+JGIi8pVRYb2bcc8BIs7+AQJSzqc6ByiwJKv
	 Ak4NePKct07BZfmqG5f05D2y+YOcRKrCBysYmHJNd/jiaX/cbOltvSfZtBQERYTwxUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="pP/WTGKj";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF21C606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 15:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF21C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=pP/WTGKj
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c38cdd5b7so104642671cf.2
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 07:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796051679; x=1796656479; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NeggT3IgkXeDJxhfobXtYJ0dSg1jaB8RdTvDbAzppEs=;
        b=pP/WTGKjGZtq4aLw3zkl7My/OypsjLUiyGuEjcqMR2VpkGkTIHdizZZSk0CL1WtpRV
         4v+LrPqMLqZkxMHPjdleVqFMg9WB7XkVZjQQgzqhdWSnOZaThc+vqk4FPFmoTpyvhLCf
         3xiHVVuIbInlLnOhf4zqsLKH2MIkuM1GP6/UNr2RA1BD4FR3qw+rQI98HESLVPP45ew0
         mHiNyMYIr7qEJHmm0y14RAfTHtXmxo1pJ1fCIVnbujt/jBPuAO7f5KrF4OBQLXW9jQGf
         ujoEGC0u50928Jw+szFZHVtTA74goLqwIgCklTHjR1tfRKIHPzZOHOJc00q2ptKuvcdg
         8mPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051679; x=1796656479;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NeggT3IgkXeDJxhfobXtYJ0dSg1jaB8RdTvDbAzppEs=;
        b=xYcEgnYD/pu113UjhaNGlCCVMzidXJ3U6dzJuWH4ck/8ccPA5h0wSmEflcmc1dFjd2
         uXVTeq7Nj1vF8i26j/NitCG7Y4aEYSaAcuYb+KXnDABT5bdNmwHd8kBzXsQCm/oc4BkS
         /cLqHs24huWBPkny/TeOqBKi7tx1jgi0ZUiJ604GpmkR2ty+tPQnxaqEDTdmpoX4mdWq
         CW+1F+asKo2u7q+6MgD4FK4IizXTq2kDbQAl0nGuEt5LsQAD7X/v5539v0IiiCTab3/t
         vDa/XaSWqPFGNaStvwIRKuylOY+6+i3CEvUmqQwvn4U/h8lq7uQqPTDsFIUuvRtftqja
         PwKw==
X-Forwarded-Encrypted: i=1; AL+hErFK7N4Xo46X0ZFfmZFGrIBvGno+2tyvlIa+3wsobXiTtuJuBVbU3UWgptyhkHT+L2tLPJkS0zv7kcE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dBBhVS17H036Iic2WFjpQtLfaiIv6nROIzajvIeb3QiHZseKL
	Rd+L64ayOnw8xOiUH1t7EGZrvJ1YveVqJN1wUIhhqTttSQHIwb0h2nmfGFRRCmn/UTowZOf6OuV
	uD3s=
X-Gm-Gg: AZFdTZcLboAi196SFxX4HuOW50ES5L17rt7436uPMxtrrbZiaxNAD3FEP8J7T9uegIi
	y3qZJwM9jFM3ecW0B75xkbG+MQeWRaPRm3HF+P1YcRxONkMNLRWuz2MlRWGufMXUTdaB+tvozKU
	+gkE7XiaXak0C318mx3AwTvHCjv6lcu5idj6KwvPu2ZeVtM+LxHLYwq1oCbWf5EI6tIt5yWf4jK
	U/MODhJUzSqcLuJmUfIbby5hRw/z7hrcgIUmpDqwXmn1IuzVvF1pCL6M1SpZiibtNRqEnc+xnfZ
	ugqfMtY3uHPDVayST4QsfdcK9/icDR3mB+J9wA3iQHBXhnXXxeTlf7v+Oau6cnPDh43iGwz5EEw
	qRzx8cbmiTlOsvpDwTt2coPmJArjIByRpyLeiko84Z23KvRPH6OH/Xn7jC9GG/TDdJWAFOqtUbg
	UsKUKNoxLgrusULjMjArKgExYAcx55erl+EXQYgBNGxw0v03Lk6gC1ws/FhnWOS1JGeZUW0a4bt
	uRup4ewDDml1mB5WSL/mu/cLk23vs51yuaRzkX90OWmkd8fKjfKiBIWDto/RDMI6UznqPF7A2eA
	5nvtXU7wFnF8RiqeaLkcmFYMBjGXhge3DX3ykedk9kY5mn8=
X-Received: by 2002:ac8:5dce:0:b0:55d:3721:8733 with SMTP id d75a77b69052e-55d76a5a9cemr647129231cf.33.1796051678555;
        Mon, 30 Nov 2026 07:14:38 -0800 (PST)
Received: from rowland.harvard.edu ([140.247.181.15])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7887b610sm280016651cf.23.2026.11.30.07.14.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:14:37 -0800 (PST)
Date: Mon, 30 Nov 2026 10:14:35 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	gregkh@linuxfoundation.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH 02/10] xhci: check for halted host before accessing virt
 devices in xhci_check_args()
Message-ID: <60bf8567-efb1-49aa-afc9-efb148117a88@rowland.harvard.edu>
References: <20261127121755.281420-1-mathias.nyman@linux.intel.com>
 <20261127121755.281420-3-mathias.nyman@linux.intel.com>
 <20261130100829.6eab5258.michal.pecio@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130100829.6eab5258.michal.pecio@gmail.com>

On Mon, Nov 30, 2026 at 10:08:29AM +0100, Michal Pecio wrote:
> On Fri, 27 Nov 2026 14:17:47 +0200, Mathias Nyman wrote:
> > xhci_resume() may halt and reset xHC. It then frees all virt devices
> > without holding xhci->lock, before the host is reinitialized and
> > started again.
> 
> It seems it could take this lock, if debugfs_remove() is factored out.
> 
> > xhci_check_args() reads xhci->devs[udev->slot_id], and only checks
> > for a halted host after it has dereferenced the virt device.
> > 
> > If an URB is submitted while the virt devices are freed, this can lead
> > to a NULL pointer dereference, or a use-after-free of a virt device
> > whose rings and contexts were already freed.
> > 
> > This is possible during runtime resume. Userspace can allow a device
> > opened via usbfs to runtime suspend with USBDEVFS_ALLOW_SUSPEND, and
> > still submit URBs to it.
> 
> Interesting, is usbfs supposed to allow this?

That is a debatable point.

Part of the problem is that suspend/resume are not protected by any 
particular lock, so it's not possible for usbfs to synchronize URB 
submission with PM transitions.  On the other hand, usbfs could fairly 
easily prevent URBs from being submitted to devices after the 
USBDEVFS_ALLOW_SUSPEND ioctl has been handled until either 
USBDEVFS_FORBID_SUSPEND or an actual resume -- in other words, whenever 
ps->suspend_allowed is set.

In fact, just such a change was recently posted for 
USBDEVFS_SETINTERFACE.  Adding the same thing to other usbfs ioctls is 
easy; the main problem is selecting which ioctls should have it.

> It seems the main mechanism preventing submission to suspended devices
> is udev->can_submit, which is only tested by usb_hcd_link_urb_to_ep()
> after a lot of HCD code has already executed and (somehow) survived.

This is because the lack of more explicit locking makes 
usb_hcd_link_urb_to_ep() the only place where the core can perform 
this test correctly, i.e., without races.  (At least, that's what I 
remember -- it's been a while since I looked at this.)

Alan Stern
