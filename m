Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976950;
	b=Op/vfA4JoeQyMc6S0niUuk7R8lIufJ9NX6ssvPgrjpfQ7NPfdpDtBafZXZHzeLpO1YAK
	 mDV3gXFCmeaVbd80JmkS1zl2TDb5JFhJjRtzL73kF417PyThR1H3mC2NuFC5OaJP+Vkdp
	 CBU8C43BatSZ4hwtHXPkifbZ3gXPYtx5szLvCT+6RiSwtc6t2t24RPPPLu2nBBU5v2Aww
	 phrx6SvwIvuBzL0kH+n3oJxFiVgT4TFwvg59WhpOyM4xQcZk1cSylPQQ4jrP83euPiLi6
	 GN2jBEJuY8kwFbvnrTKV15wWcCUiL11SbZiI+ORQ1X5gmMlbztphrB16LV4Le980qYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NdzoPnn5eXZn6rr7TRYgat9WwhgLpZF9U9WH8xQA8wU=;
	b=tJKxhggaIqi9qaYtI3rY47GVu6zb38vCll41yOGGhtfeHAnUKEN5l7YLlSEUVf87aWam
	 2t8ZtB6Qb3a2EqWW+MS6NTChXBZO/XxBgbc1llgM2It6Zd18tvRT4JlDHXdjF/P5XKYLo
	 YYVdQuuNn4xKZOiTOTLhcBgV4IoK8k81YFVdMS6KCmm7Er4R7IS5saDUNGOREecO10Tln
	 4HL05PtiM8wg/intzuYvh9FCJG++Y/ynpRXy6RzCOJgIUdaXh0i5+iQrrTDNsVVCvG6Kx
	 zzfQ6mVmc6264Q/AKkG+wkoWrwA20wFlwvP/oKE3rFGjwhjN8E0Zkqk4PzKKEdgzfnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=DZ38qxc8;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3479606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 22:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3479606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=DZ38qxc8
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5361e313e63so12747341cf.3
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797976949; x=1798581749; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NdzoPnn5eXZn6rr7TRYgat9WwhgLpZF9U9WH8xQA8wU=;
        b=DZ38qxc8Milh8A2r7uZqU5uIFa9BQvj1lUlbPcG7MdOgtqVgMiDnTsJkv6qwG5ABQD
         iqLwlsxBpLZlnNgpdHqIRA4n7kVOL/u8HQ9Q787ojos6vmYTMoDCmlTSiBybow7+Wb8H
         WXEQE3mhUyaE6d8VO7Ax4B4AWCLK4ZHLJ8bUhFfgg/9kqDQfaTG9kTRRR5L60KmGm31p
         yjkA7ez8/4sLP85gQgIvfslj3OAHZ/vNHMI+z4IZ+aUYBFwDTkZinaU/jnPfBc/7/uvV
         9aQOVQrXbRAxFgPSmg3kB1l4jsoF2pz3Gwm64u3MzkNBDlO8axzgZSj4+z6efHwHjulI
         qYJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976949; x=1798581749;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NdzoPnn5eXZn6rr7TRYgat9WwhgLpZF9U9WH8xQA8wU=;
        b=OyDDS8yR/A7Uge7/6Y0Z7I8FsnF53anIpXoZnxPvx1vgkmdMPlqt09+tmC9Na6TRra
         OV7sBOoCtMkDWEU29qHLbFmIN/sgwOJkgAWAocUf0hEaReWUI3nIHoinvCAmM/hLjLMG
         ewmjQ74o2Z4tNOIl7tR+8j+KubUe0NDpO+egZtPndaxOMw6BrUYEadnzOv3Ow1pWNfzb
         8uO9JcmHCrm5aCrk3QT0dADVhQwMiYNN0+dFbFX8kE58O8zjK9+iXZVBy1eObNo6QHxM
         YbXVgRAT06a2E7RrMkWrySygR28y/4FbSfUetZ0ZHJwJEWpQ1gs3wDjaw+FKhyP4WI0E
         ec0Q==
X-Forwarded-Encrypted: i=1; AL+hErGs2tf1uLOMRecEBochTMnYWlVC3Y27TgA3/iMG4L+fSjj52nMtBuQ1OKgZAjD36eBd2RxwJNkwr9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH3pzRRpax5Y6qMNt6KZADyc/3WlVckK9JdGTUDdclrxrPzWKi
	JYr9rN2yw5CcPYD6Tn2f04geen9FdimtXofrYkjsOFG75Fl6JkUcrigbq8RSYiG2UQ==
X-Gm-Gg: AZFdTZemaZM6kx1hJ72JNMMdUZ46YUtd0wOgzF4E/luWLU3WAaqeOeabeRTHjSQM+1J
	LG21uWiJzB9UirvUtEAiDscTH8oIl8EYXYgcg3SdO46hargW0uchbEaxaQRLmbTFvy+3HPlqeg5
	jj0VUqqkhrxngSEf4kswAydDrkRbREXQ4m1Dmm8Xt69qxetN+zDXm1YME4N88AkJROBShiRLkGx
	b3daSDLspNmWOmimjnyly1rjjqu0ea/meJUr5GQBPctEC8DTzQwL0U1vt08UCSmg6NcoelKl5Bg
	RHO7HvfYz3+Tcc3Sm31e5frRhEkM2Q0MYlsOH37CSIKjEcDRwxlF3UJ6oLWqoKMfbiNp9lhaH+M
	e5PtnooeE13sGaHFAwNC0GPRzo8IZIjGq1L4c2Pq/5APjGtDcfSq6KjgyqdA8/IImIrmhk56bCc
	lBNzNVUWzd20BNoIEEWLnMwNdJtyiWWMv8KDI1/KyV+Le44Scm38zmcv8K5zzRKJQ0wwUIeXd2Y
	5QTza+VpRYTOG7CtqRASg2fBSgj6jHoTDEwj4SYyc4WaJRedfYkVaCNGGP960+RNrhBRffgfDVf
	hlU50l1hx6IDGDhipxsilXCT38/MOWvhpKIXim4OfdPocvTFQIY=
X-Received: by 2002:a05:622a:14ce:b0:560:7779:14c0 with SMTP id d75a77b69052e-5608f3bec59mr63336861cf.6.1797976948473;
        Tue, 22 Dec 2026 14:02:28 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653c03sm102484931cf.12.2026.12.22.14.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:02:27 -0800 (PST)
Date: Tue, 22 Dec 2026 17:02:25 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: stephanbotesIT <stephanbotesIT@proton.me>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: [PATCH 0/3] usb: core: harden config, companion, and BOS
 descriptor parsing
Message-ID: <3805ea2b-a693-4e09-bcbc-c7d1b4351ac2@rowland.harvard.edu>
References: <_tQCVIlaUKxO7vj87uyr9xSpUc1glwDccBxoAMfidnhCMCwAIPPLRLJlWF-uT0dy77z3CEpFVzQ7woBTwI60BInCX4KvdMmwYWZCntofo2s=@proton.me>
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
In-Reply-To: <_tQCVIlaUKxO7vj87uyr9xSpUc1glwDccBxoAMfidnhCMCwAIPPLRLJlWF-uT0dy77z3CEpFVzQ7woBTwI60BInCX4KvdMmwYWZCntofo2s=@proton.me>

On Tue, Dec 22, 2026 at 08:16:56PM +0000, stephanbotesIT wrote:
> Hi Greg,
> 
> This series addresses three descriptor-parsing bugs found during review
> of Linux 7.4 drivers/usb/core/config.c (3 patches, +31/-7 lines):
> 
> 1/3 usb: core: reject short configuration descriptors before memcpy
>     usb_parse_configuration() copies USB_DT_CONFIG_SIZE bytes from
>     buffer into config->desc without checking size >= USB_DT_CONFIG_SIZE.
>     When the second fetch returns fewer than 9 bytes, memcpy() reads
>     uninitialized kmalloc() bytes past result. Check size first and
>     return -EINVAL.

This fix is in the wrong place.

> --- a/drivers/usb/core/config.c
> +++ b/drivers/usb/core/config.c
> @@ -664,6 +664,13 @@
>  	u8 inums[USB_MAXINTERFACES], nalts[USB_MAXINTERFACES];
>  	unsigned iad_num = 0;
>  
> +	if (size < USB_DT_CONFIG_SIZE) {
> +		dev_notice(ddev,
> +			   "invalid descriptor for config index %d: short descriptor length = %d\n",
> +			   cfgidx, size);
> +		return -EINVAL;
> +	}
> +

The check does not belong here.  If the check fails and 
usb_parse_configuration() returns -EINVAL, the empty configuration 
information would be retained, which is not what you want.

Instead, the check should be placed in usb_get_configuration(), inside 
the conditional block that immediately precedes the store_and_parse 
label (i.e., the test for result < length).  And if the test fails, you 
should kfree(bigbuffer) and goto err, just as in the result < 0 test.

Alan Stern

PS: Greg will probably tell you also, but a patch series should be 
posted as a set of email messages, one patch per message, all in the 
same email thread.  Not as multiple attachments in a single email 
message.
