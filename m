Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049349;
	b=Ci89PkLj59i6lB5MNzlDkfAoCGKF/rRTB1paTKV1xAXI/SWEuQrMYTJVqeH/aAKMXO6b
	 gCmNGpAIgBifqF0aMdrA2dCRWD2CF0CklhZR8uvLdcAQC96eiKR1w2QZlv92fWai36G3J
	 nwNuM9tFP4P1vaG9Uu6lA1rQNs+mTrhvCmWMwJXDoK3FKVExGLBCeFJ1roZZIvJ+q8kfY
	 g4y8UfOYUS+uyv5/8R/MeKXz0kx5wxgMJnDeNdG5dUJ8ze24+jzrsXsay4BS8wMiYgIV1
	 uEIyvjKkyOvHc2zTFIf3XvZhO7D5N7xPhBqmhBRBEMOP32QBk+R2y++TsNf4wPBL8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vpTz4JF0KCjKvyLpx45M54fxR4G0OsWc1IEC0H5FYlY=;
	b=jwDMPL0uaR13AZK2bfiHYZM+b/c4uqNIGsQbysg76nPOGyGMOEoow5SLPtJwCp+yzCVm
	 /M6xj8kZoz78mBMAeLG5FCU/oUumeQIxeWiv9FstgwS57dJ3kZ0lODAqVM0OyRWifF6DB
	 hNJNlliTnjEQqsXnBcryprz6qhqoKn3K/68jESMVj0z4+bMU6dOsIMb0d+Wq+JbhQAN0+
	 goxb0hC9pdjXZGwMDoAkCqdszSPVnnFppqkEMhYnE7SHNfc7szASFZrNAWpT/VmqF9hUC
	 qLljSD8q/L6Ms5I5oc1HqfL2GBygss5EzCGjZViobrgeSGflYfA55g+tMgPpZ9HTV2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=X6DkUL7R;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9DE606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 18:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=X6DkUL7R
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952e66f8555so232390685a.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 10:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798049348; x=1798654148; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vpTz4JF0KCjKvyLpx45M54fxR4G0OsWc1IEC0H5FYlY=;
        b=X6DkUL7RX6hJ93nTZrU0I09EkQmPtMphKV2NxqqTOFhhyGO8KTRgcwzNnYm2CVkHvK
         1md6J7H6i9qaME0oMN5z5WCZm0w419e854oaSOu2E0xrn4l3My+F6fEDL183C2hUn8Ow
         5D7vcwE4hK8CVTO0wTZiaOA6rCAfdaIDIAZd/Cwimyo4k0s6numMWODmoxcoYoa2cQ2P
         96gjUACedUVHNuVIyaXFLYZKpJuGEXR6olHkBY29tTP59F6Ap1GNu94KRMk/ny5QJ/xW
         FoK0FzGQPdymVeytCGYHpctD3VQ7QQIfUhLvet72FSRH+vXitWQantaPk66SQTYn773n
         cqYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049348; x=1798654148;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vpTz4JF0KCjKvyLpx45M54fxR4G0OsWc1IEC0H5FYlY=;
        b=noCC65q6jt6RQ0XNMbEhCTwSulcYBbgEz/dNutqimHMkT2LFaJqyG3XGe20drY61Km
         Mo54CCvpF2IhNlRBLP1lhbWIHIzafNI1yOVXen1zioWu4uVyjxzXktzjCFDAAQHJDpED
         J9DYQKyW13YsMBdoMI43I22ArjezUEIM0xHctKWQuQFZG6pSWLgsHN/FsF6GxLYH419c
         NVGSJdE89ePSV6Ys4+uvHRJJzUeWs/knee4G67jTBX1QnO7NJ50qgcWaXyxHH2iNkjC8
         weP6Na7WZb5J2UF4frtm0IJ+r+P3cOzuHCj0ft6aWcBoH08vB3ucKAF0CQb5HtCzl5LN
         5G9Q==
X-Gm-Message-State: AB4q+uGVTvVrA7bPTZhlXBrm5kz/CrH7RLiaLRlAAHhzRRNHW/JZka3o
	6MWZ/IVLKULE1sAPM5cI3GKKvPhrpFm9T6i8Cr3oBuUvAjrwggXjbcQp320slI3XTtmfyquQz1R
	di4DONQ==
X-Gm-Gg: AZFdTZda8SEI5nr8UbpgNGpImcY+EDcf7qeoNIH2kyWjKs2z3nUmGiYhHWUbswmzVoT
	4WFhZnQKjTJAyk+d+S4FxojE1ivXbUXM+vGWvBFuXj4ji0zNMGS0UkZrcl2pAGao4WQqFPvC+rS
	BmW67mq3Z3o5MZeY4f3SFu5hCzdvkL9+Kl+64G07NQucOrT4DKVg7ldGRjLcUu7y9luTtZsTdkm
	GiILcrIgZAS1AJ1fAK1mxmiC76FqWDlqujP5KyJimpmBBpffObFnG107NKPKA6ny5O83W4dZGp8
	Qe1C5LVScOW/PgbEkpsFnW4bUsyIPocSD7mH+BmS9oAgLNye9Dm1OymU5D0MzvjK+TZOWH/dLeJ
	ciR40hYnbX2RooE97jnOokT00ByZZNPcPAykYOPu9spak4ygOs90MxNkW4j/O2KYpapDaE+BHay
	tBqe88Z1j3kXKEBct/cPh1racbkaSRnT6qeMnexo/CKYRjMtgxYZYasjodD37KDW5meqenBkqAY
	C7K+HPivLA9qusx6l97Wy/K9BUzdj3cdECEIxgqClAtRirHRrhdJtt/6vRF3sszya5+a+hFuwww
	BuLDHOUZZRsOBAjDQv/KqanswZ3lOaXRua2CWXUpKHfJSR/Z/nZqwVEe8kjFCVbn/zBHV2he05C
	hHLGFq+TBN6jFnufZ2FFLbzGPooODvpTsvmHQd5Q=
X-Received: by 2002:a05:620a:4013:b0:953:d442:5ef9 with SMTP id af79cd13be357-9562bf0814amr1015138085a.24.1798049347589;
        Wed, 23 Dec 2026 10:09:07 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350376sm1096137685a.3.2026.12.23.10.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:09:07 -0800 (PST)
Date: Wed, 23 Dec 2026 13:09:04 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Subject: Re: [PATCH] usb: gadget: f_sourcesink: fix descriptor leak on unbind
Message-ID: <9909f4fb-f7ce-4e10-9a16-44c659022d2d@rowland.harvard.edu>
References: <20261223001726.3714481-1-zhenwenliang@google.com>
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
In-Reply-To: <20261223001726.3714481-1-zhenwenliang@google.com>

On Wed, Dec 23, 2026 at 12:17:26AM +0000, Zhenwen Liang wrote:
> sourcesink_bind() allocates descriptor copies through
> usb_assign_descriptors(), but f_sourcesink has no unbind callback, so
> they are only freed in sourcesink_free_func(). Every bind/unbind cycle
> of the gadget, for example by writing the UDC attribute of a configfs
> gadget, leaks the previous set (a few small allocations per cycle).
> 
> Free the descriptors in a new sourcesink_unbind() callback, as commit
> 3b6b2bb5170c ("usb: gadget: f_loopback: fix descriptor leak on unbind")
> did for f_loopback, and drop the now redundant call in
> sourcesink_free_func().
> 
> Reproduced on next-20261210 with kmemleak and dummy_hcd: 25 bind/unbind
> cycles of a configfs SourceSink gadget gave 53 leak reports through
> sourcesink_bind(); with this patch there are none, and loading and
> unloading g_zero, which also uses source/sink, stays clean.
> 
> This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.
> 
> Fixes: cf9a08ae5aec ("usb: gadget: convert source sink and loopback to new function interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
> ---

Acked-by: Alan Stern <stern@rowland.harvard.edu>

>  drivers/usb/gadget/function/f_sourcesink.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/usb/gadget/function/f_sourcesink.c b/drivers/usb/gadget/function/f_sourcesink.c
> index e9aa553f2525..1903de1b3f7a 100644
> --- a/drivers/usb/gadget/function/f_sourcesink.c
> +++ b/drivers/usb/gadget/function/f_sourcesink.c
> @@ -450,6 +450,12 @@ no_iso:
>  	return 0;
>  }
>  
> +static void sourcesink_unbind(struct usb_configuration *c,
> +			      struct usb_function *f)
> +{
> +	usb_free_all_descriptors(f);
> +}
> +
>  static void
>  sourcesink_free_func(struct usb_function *f)
>  {
> @@ -461,7 +467,6 @@ sourcesink_free_func(struct usb_function *f)
>  	opts->refcnt--;
>  	mutex_unlock(&opts->lock);
>  
> -	usb_free_all_descriptors(f);
>  	kfree(func_to_ss(f));
>  }
>  
> @@ -866,6 +871,7 @@ static struct usb_function *source_sink_alloc_func(
>  
>  	ss->function.name = "source/sink";
>  	ss->function.bind = sourcesink_bind;
> +	ss->function.unbind = sourcesink_unbind;
>  	ss->function.set_alt = sourcesink_set_alt;
>  	ss->function.get_alt = sourcesink_get_alt;
>  	ss->function.disable = sourcesink_disable;
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
