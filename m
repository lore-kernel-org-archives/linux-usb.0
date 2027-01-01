Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829541;
	b=Pkrd0LJ60R2wD+BRKGnbgo1x0C3U5yyquFsLf1uLaxo1hXoENoJVaYGoM1Btf54DAHTR
	 nZjmpPfJAzBXwBFk+KLVDq6mrvGGIhBfoTGF1IG/3I8lhT32QpBDPiLq6o3lYtsudcl0C
	 V9a9eIcyp6VgdVWxV0J9Rx9jxpTBhA0zvT6uSN7V1gzvcsrahIe8rR02JTpVzgY/EPSmZ
	 zvKykAd3VBx2RJW9qTJWpshN6xc0NGAAPyS6psHyfbFDgjFuQ5WdhUJKIrU+vS0RGrceV
	 sF8ZZHDKyZqQvrKheKiHRejmeZGbq0u2Z70ZAEDZNCQKXpNZsfI9y8wmoKQWGquc9rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OpG8LjHQUbVNS3z982XjvqzvmL5pjfN5t6raYB8ItnY=;
	b=2FlwHozwCNEK7N2C4iEo3UYYllDI55WCFp1hJnVXaoy61SYe65yYq4odSE/CNjXi5G2w
	 BKLazHPzfF9Xq2d6Ta+BhnoGUxnBin9g046QzxzynDXwhZo7NvOEAi4DEW3xf3JSj1n9l
	 SVz30Serntd7oZ5TolH+KZJwF5e+S73+Tci9RuAP47pNIun7+biOKSxE0LTS2sYBs1I+T
	 wkDWu+1zTJb47IOXVoCWHDZriCQNy34d0QFjhQ3E+Xggq6MeS7srWVfk6y5HJ93Qf16hn
	 5NbZeCfvwSBDBLaW00Ti3wS8paAlK37LfV5J2u8j6s10OTXMPg81mAxAS6R44kKzaJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=XP5w43c0;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0047606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 18:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0047606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=XP5w43c0
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-926613a5cf9so33943836d6.2
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 10:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798829540; x=1799434340; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OpG8LjHQUbVNS3z982XjvqzvmL5pjfN5t6raYB8ItnY=;
        b=XP5w43c0OMorI36uiJMiN6LB+hCIT2FFdiVElV1l8AN0WOz7NG1gn1BEFe/I9C/zbx
         esE6VY6CLcYFvHe886SL0MYOTnopmhR9W4+GtoCiqAf0neblhgZSePzSYTuYwWL5LQlL
         mRmkW1xIa8clqyG8DBSMgfXTBsayAuRIIv/VduQl6F+I+gOMWFzXM/VklsX+BgX5OjCh
         3QeKq3PDnRu/stknaGo/F6QPyV/ViYzsjUQEsJQnvFUG8HgygrFZpudtRN6PGuY2u/YV
         87QQwYjoKTBAj25uKQvbiUFgjHoC9A56440XVTtpa1B0PPFoaC4JmKw3n2MdJJuHkaZK
         JNxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829540; x=1799434340;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OpG8LjHQUbVNS3z982XjvqzvmL5pjfN5t6raYB8ItnY=;
        b=KxSOUD+6wBDGBRE5LGPPNiFSijNMlw2yzLAxrKsMTUdb/9qByQv08DTU6gRXXK964t
         b3V9m+sHgMm5mP7KqyEiYHl1wAN/+G+uEKofz0Kg1MBI+PMws2nbYiCCwuNS1q0yOeuC
         MWCv+b7165Iwsw6GixMOzGGBjF8ro5opsYccKkA4H5g6pV9Ol63nJq3vXBImJMmgV9t5
         svM4dkdVwviyRg1bMaZciayh4TawGrf8H5CWVokuIevGbvxOhTqTfaLhAxipZwkrpFiv
         vyL8dRgQve9xzoWeQ7N6Aqu808AqzyJPLRWSJi1DkPpz9CqkluDtPgz9y74m2URELbQ7
         iQng==
X-Forwarded-Encrypted: i=1; AL+hErEFn6oCLAFgFH677FaPdTJ6wcjZ3nM2Z1BQz5jANLw0cY0fk8dZgGJW3chR11zghOu/iJYP/M/UAjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdIuTPxYxv0gHREkurK/XZe5a0z+JtgkktBhbzWX7BqIXV4aVf
	pUcS57lykBnxXnVmQSQm0y+R6UVHkxiF7euMEjguOBs2AAIDPvo544rqCTdtKxW2HCLDHHySadX
	+V6aQCw==
X-Gm-Gg: AZFdTZdBJE7j2YkqAbmqhZA23PQUC6wY8nzCGdyIcGmmSurnU0EZMUBHP816DABPadJ
	gax51S6SyMRcjq+30AyWQXR3+jG/T0pSK9uda+yBMpdUOivo0ExLLRRg55fCQWkp8KvesFa3bPd
	WR+P9Ki4VfaZHrhMOXoE6HPothtJW+yq8WwZpLu5HFPb2yFOT7DoY71ZviW5OZhGGBdG09u+43Y
	4q5z5Nmg1QI0jXft4Dz5Nf1yb7FGOGKEO3CQ8O71Yf78rWhPwEkPbGBYNYYlhSYoAp3VvlF4wta
	iN1j5tV1EWYKcWNACUPp7nhYsgbmczgwaz75AQusjGINDL9v8ouCcVQ0yOs+uyJdzNxNGUndniM
	e0wV43HdJOOAIgTyZi1QWJREwHnwmMyER3HxWNeQb8StJpivLHxfrl0tCufHsnElrIBye7FoIbL
	pOtnVx4fvKizg7M0o41q+fmyShAEZJTUgNUqRU9ffy4bL17Rp39bpKooaeX4p84Iauy7S7PAO8p
	IEWqsilVOLCkP3+G7Gyv95bwTLmxUqK5hDgKih0vlGVMUBku9jdSIHZeZ5/o8ljRPFkCKIVFyXI
	ImGcn2/u4Jx2Z2/VGRRpxY22rZFBYx32DMh9pfPnDgGhD1MMag==
X-Received: by 2002:a05:6214:d8d:b0:926:5925:4a88 with SMTP id 6a1803df08f44-92659254ae9mr607966716d6.39.1798829539757;
        Fri, 01 Jan 2027 10:52:19 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248fb96536sm300058676d6.4.2027.01.01.10.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:52:19 -0800 (PST)
Date: Fri, 1 Jan 2027 13:52:16 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] USB: core: add smp_mb__after_atomic() in
 usb_hcd_submit_urb()
Message-ID: <aca14c4b-de69-4c21-8452-a45bb6728041@rowland.harvard.edu>
References: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>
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
In-Reply-To: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>

On Fri, Jan 01, 2027 at 11:42:27PM +0800, Yang Wang wrote:
> usb_hcd_submit_urb() increments urb->use_count with a relaxed
> atomic_inc() and omits smp_mb__after_atomic() before
> usb_hcd_link_urb_to_ep() checks atomic_read(&urb->reject) under
> spin_lock(&hcd_urb_list_lock). On ARM64 and RISC-V with queued
> spinlocks, spin_lock() is acquire-only, so the increment of
> urb->use_count can reorder past the load of urb->reject. Root-hub
> submissions and zero-length/PIO transfers also skip map_urb_for_dma().

That last sentence has no connection with the patch, as far as I can 
tell.  The part about spin_lock(&hcd_urb_list_lock) also is unnecessary 
detail.  You can just say that there are no full barriers between the 
atomic_inc() and atomic_read(), so on ARM64 and RISC-V the increment can 
be reordered past the load.

> usb_poison_urb() and usb_kill_urb() both execute
> atomic_inc(&urb->reject); smp_mb__after_atomic();, unlink under the
> separate hcd_urb_unlink_lock, and check atomic_read(&urb->use_count) ==
> 0 on wait_event()'s fast path.

Again, why do you mention unlinking under hcd_urb_unlink_lock?  How is 
that relevant to the patch?

>  Without the matching barrier after
> atomic_inc(&urb->use_count), either call can observe use_count == 0 and

What calls are you referring to?  Do you mean either routine (i.e., 
either usb_poison_urb() or usb_kill_urb())?

> return while the URB is still linked and active, breaking its
> idle-on-return contract and risking UAF.
> 
> Add smp_mb__after_atomic() immediately after atomic_inc(&urb->use_count)
> in usb_hcd_submit_urb(), matching the existing barriers on the submit
> error path, __usb_hcd_giveback_urb(), usb_kill_urb(), and
> usb_poison_urb().
> 
> Fixes: 9a9bf406df3c ("USB: separate out endpoint queue management and DMA mapping routines")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Verified against torvalds/linux 4282ca8931bb and checked under an
> AArch64 ordering model (before: submit sees reject==0 while poison/kill
> sees use_count==0; after: prevented). Not run on ARM64 or RISC-V USB
> hardware.
> diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
> index 7869403..445ba3f 100644
> --- a/drivers/usb/core/hcd.c
> +++ b/drivers/usb/core/hcd.c
> @@ -1523,6 +1523,8 @@ int usb_hcd_submit_urb (struct urb *urb, gfp_t mem_flags)
>  	 */
>  	usb_get_urb(urb);
>  	atomic_inc(&urb->use_count);
> +	/* Order use_count increment before reject check; pairs with usb_{kill,poison}_urb(). */

Please copy the style of the comments at the other places where 
smp_mb__after_atomic() is used.  And don't just write "reject check"; 
readers will have no idea which check that refers to.  Instead say 
something like "check of urb->reject in usb_hcd_link_urb_to_ep()".

> +	smp_mb__after_atomic();
>  	atomic_inc(&urb->dev->urbnum);
>  	usbmon_urb_submit(&hcd->self, urb);

Aside from the contents of the patch description and the comment, the 
patch is okay.

Alan Stern
