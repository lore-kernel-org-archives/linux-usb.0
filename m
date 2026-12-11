Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026410;
	b=hrnpNKS3U6j2u+lSDv1GKS2WBDqsd17OLy7XZBJ0Tw4NnvMtur8AG0INuyyV0uhR46El
	 5jnit7bBwAW8gywxfPww73F4pXArE+pjt7inqnQXvqAkBK+9RXyMLhf87rlt/r5EEE6fJ
	 2GR39TlzpqwGLcCl1TEBc1bY6D9RHDqwdMxTBAX/uf3ECsgNMHnHwFkse69LY4qAdMwPR
	 mxBJk6hiLvo/nvyYhxr0IVcToyvcEA0UwLgzTId6n8jq+c9maX7ozzQk2o+AlhqG7ed1r
	 EkrRmnXqBo9zRUVmqkOOVeMJiDIeXkKwsgozJZTcHKQwbDO/XElxipmT3PMRASvS2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aIhTJxC2bbqETnbTlBq4OhywWRe0ypscyj0e8ofoMo4=;
	b=VMi99EIw3c1RH9UFcY7V+WWeO7BV/suqiGS8MJlIDbBj7unO6V/TMp8gbYD2YiCyULHk
	 Ref+bZeE9+HfaOw/MkDjmlU8XbNBZ/AZPmJaADrP3+V4a3B9lqMrBQug8EnXDjt595o9f
	 BLiqeE7QBxXJ2efB9rfS96RbNZu7tmmEkzoadJkGdyAFHPCBfkdHlvhhVE1nxl7j0MuVw
	 Hz9Piuhn3P5afgqygOOmrE9xP91dkv83Wf0YlRmPjTAI1Xo15pjJrpxih2lprhqV96QBR
	 Cu0adbnxpRK2c6u63dDNNP0EhUdF9bKkdy6/STo4wXXfADiqsbDpWTOCa2/ZUbgl5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Shxnu4aZ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05140606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 22:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05140606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Shxnu4aZ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so828110f8f.1
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797026408; x=1797631208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aIhTJxC2bbqETnbTlBq4OhywWRe0ypscyj0e8ofoMo4=;
        b=Shxnu4aZtbhj3TTUWYlb9nRrnNzDOTCfthcUpj6nMIcPaiBhiucVwBUh+ZnkTaCggh
         oNRp1mNkB4V8SmH8IjLVY1x5Y859SuNByC5ZnOVWSRzYviFRZ4OldP/AsCxebDI4uYdl
         0/HJ/vPQaoIoBZ0eKuHzpCeQK/k4b1K6zQgW2RqlIvOHXLXTRAaPtqTCxMk2PM/VkNCI
         bjfCFuD+AJaEBHWqPAhnhHlkseaWuyeSmGnnvJ6izy7xCE7QaL4C97CXxcwZXvUYRRU0
         YDGo57s1h8p8SK2+FgyshObez2Xx+p1uMkFwE5mZS8WNkEMfvI673/HpwSeqd229fzKh
         AuxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026408; x=1797631208;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aIhTJxC2bbqETnbTlBq4OhywWRe0ypscyj0e8ofoMo4=;
        b=XmA+XJYNVAMnM/S7/zNhqdNOBtc+dZGIukZQVQ4k61uLYy5cwXAG22sgcnyTaZ5vVP
         mDirrp0G4MFsDJZjgl1v8AUpnWYD2av0+ottcms6Twchqj3ldQ/QwC3B1V2djot9Y/zc
         bsSkWB2lGYUEcJyNKjLlBsOcbkxMn2WeT5xT+vJSeMdad2ZJmylfao5ACwkWvnZmgAMD
         NpxUjikME7Nw2dSoSqb0bgxPuzDlNEwoB5IVOKmO86BNCT8UDBnYv3JeFn/2vuPSoSGV
         p85Dztge3uWO6qn9Za7pNx0fy85yYNCZLYI2GBsneoa+fcVHb/uTspzzQWBy7r9L3gOT
         Lz3g==
X-Forwarded-Encrypted: i=1; AL+hErE82HtuoP8znJ1HLX2CbwW2cfOaF1VrKgU3+Yv91v+XfMlK2n1Sp9mcxZ+j4/gQYMpdQlPSNWeXHY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWkZqb2JbhTtSH0RnyaPU8QxAvdN/ziyJVflFBrAcqDX2HE/WC
	Vxp0XB8BkO8F0VlpMT7DfJRaa68VrxhaNRL3Y6ifYzEBUquTv2s/Iq8fU/zWlg==
X-Gm-Gg: AZFdTZcbl6Ej/HMQw3Mp5aqXneIUPyAqXEwrJrhX8SIo7BIitKIvY2s4Pqq45bJdrRo
	Xf+OqD717rVghF//P4SzMtn1h5UVPkSEXa59zZBandmXfnF47bzz47qQLBShfnkshM8sthMyfZN
	ZjYrsHg/z02Gl3+2Wz9qmOISkqb2AZ8n3cqzQsWS+puGyKfxcJuTj23ox1wK14k1ubvYc3B23M5
	4Ds09zHBcd9Gyx9MxKNlS0FdTlUX5qqnDdggxIU8Fid6tF6Dopy5vkL2YAk9rrc9z+Ocpnxj1XX
	ROnm9f3IyT8g8pdHUf3+fH0ahMCkDyf7A9gPCxVG9Z08KBSBOh9RaLlaFtyMMSI6Ei199VEPpye
	OBBLA2JIc5Lu0Wjc8Po18X1DQYGZ4CQ44MJFLLhVVxGima5I5XE2o6g5EX3fBnabP6MMlDbySK2
	t+SCfbr+2aV6qqk1WH99ZXIgeWXlLsdmEX5JvxwXBKdqFoPhST3CpcFqbLEpU1t46o+WHVEjwOP
	hnpYaX+K7+mhu38obpT7WiGHpnipViw/kUsq2ul5gMElg2xd9xCguOF4SNqYGHaDn+ZPzdNt/L+
	QpiDog96Ul+eqapPFOri6xBdDbdLhDXovfsnxCwd9rTrnMUioxxCsa+noSXD
X-Received: by 2002:adf:f7cb:0:b0:4c1:62a7:175d with SMTP id ffacd0b85a97d-4e34037bb70mr5817320f8f.40.1797026408351;
        Fri, 11 Dec 2026 14:00:08 -0800 (PST)
Received: from foxbook (bfi64.neoplus.adsl.tpnet.pl. [83.28.46.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a13bsm7607762f8f.23.2026.12.11.14.00.07
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 11 Dec 2026 14:00:08 -0800 (PST)
Date: Fri, 11 Dec 2026 23:00:18 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Oliver Neukum <oneukum@suse.com>
Cc: "Neronin, Niklas" <niklas.neronin@linux.intel.com>,
 mathias.nyman@linux.intel.com, linux-usb@vger.kernel.org, Alan Stern
 <stern@rowland.harvard.edu>
Subject: GFP_NOIO in USB HCDs
Message-ID: <20261211230018.614b98c0.michal.pecio@gmail.com>
In-Reply-To: <e086ef80-8a0e-43af-a337-0be5c7e5919d@suse.com>
References: <20261201194134.265480-1-niklas.neronin@linux.intel.com>
	<8a699e57-f1ce-4de3-9813-66f4848231f3@suse.com>
	<9cfb3c17-1ab1-4950-b405-b6674e40a702@linux.intel.com>
	<5f23730b-ae19-424a-9721-999f2b5ab50f@suse.com>
	<2b930f8b-461d-4c0d-9c02-d626f8e00beb@linux.intel.com>
	<e086ef80-8a0e-43af-a337-0be5c7e5919d@suse.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 8 Dec 2026 13:39:12 +0100, Oliver Neukum wrote:
> On 08.12.26 12:52, Neronin, Niklas wrote:
> > usb_reset_and_verify_device() is called between memalloc_noio_save()
> > and memalloc_noio_restore(). As I understand it, that makes every  
> 
> AFAICT it is called thus from usb_reset_device(), but
> not from finish_port_resume()
> 
> > allocation implicitly NOIO, including the GFP_KERNEL ones in
> > xhci_disable_slot() and xhci_alloc_dev().  
> 
> There is a further subtlety here. If we look at usb_reset_device():
> 
>          noio_flag = memalloc_noio_save();
> 
>          /* Prevent autosuspend during the reset */
>          usb_autoresume_device(udev);
> 
> This is problematic. usb_autoresume_device() usually does
> the work itself. But you cannot depend on that. If a power
> transition is under way, it will block on that transition.
> That, however, runs in the context of another thread with
> its own memio flag.

It might be so, but is this xhci-hcd's problem and not USB core's
or storage's? Are other HCDs patched similarly?

Documentation/core-api/memory-allocation.rst discourages using GFP_NOIO
directly, preferring the save/restore APIs. It makes sense - you may
add this flag all over the driver (Niklas Neronin elsewhere pointed out
another function that needs it), but nobody will think about it while
working on this code later (case in point: see present state), and most
of the time the code runs, the flag isn't even necessary.

If core and/or storage could wrap sensitive calls appropriately, flags
would reliably apply if, only if, and always if they are needed.

Regards,
Michal
