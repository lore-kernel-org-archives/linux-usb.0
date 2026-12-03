Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354683;
	b=OwNT0fWxtGMR8M6IuplaVe9zEdogTmQl8weJCG5nA+FVq3ZnRANHTv85nXW1bga4eaOD
	 ZV8X+2KdExBd29xI3qpDQVUyAl5KAeuS2IsMSbIM/bjjPw2RJdlGcwWTUVSWngJ9zGFZg
	 0U7c0HTavoErsS0lcDIjvA3PXIMRq9blDZ0azNKwLu2ZZtPRkqzdT+V3tLdBsSMh2D1Ha
	 4nFxeBVv8KqF6E439QxgqXUUU5wPgvt1yuAY8ff1cHlo8OCzVMVbv2KCtkqWVc+NvakSi
	 /Y2dKpaYOjc0+vmU6hrbyCaRS/EHfA/zkMGRKcK/q5QQgd0rCfOdzgEXeILf8JpfOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354683;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AbQfzQxC5qJWuvy4nVLyv11NL0LMMBNGU2MOGPCuCzY=;
	b=u3s7ywjP+kkMNzDK/mxYi/l8F7K8wVutsQq2kVOxw/0uAFn6bQqeySVR2DZ2IMbndNsq
	 h420DuTTmFD3r/kbZlHKYocmoP2BJh1ooORPEcelmp4BKTpaAZm49Qpam8X6kEarNDAiT
	 Y3o7gKm5ZmQ14llSpFbiXYi1rmLjx2o60AN0YzK5QJ9qEwSqdq+yLddHFZDEzch64MpGa
	 lkaTGVdKVzU8Nr909TeCqbn4y+q8cpG+3zstz7f1BsPvgYEqV6zsCOLwHXbl9L7mIXH8J
	 ec+FgUwAwpemZvZbvTxPOS32i7XXnPODCGt4zfl851p+8Kpa4I0iv53HH54nMNN29Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AuCoJEfQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FA0606A322;
	Fri,  4 Dec 2026 03:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AuCoJEfQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703481F000C2;
	Fri,  4 Dec 2026 03:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796354682;
	bh=AbQfzQxC5qJWuvy4nVLyv11NL0LMMBNGU2MOGPCuCzY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AuCoJEfQ2VhC80sZYQzLsOCtm4DCmVH+dwrfBi6wNib/wJIh1ejfd0b4Xk7UViLio
	 efI0AcaTqRc59rgglkXSNIuOg+rptCcZWk3u1LG0mkUHzF871oiy54T6OYVmowMuRh
	 olvmQezn6hOK/wTMbKLnEbRO+vlqJ0UN45SF+DYs=
Date: Thu, 3 Dec 2026 19:19:17 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
	mathias.nyman@intel.com
Subject: Re: [PATCH v4] usb: xhci-pci: Add Power handling for Card readers on
 Apple systems
Message-ID: <2026120356-condiment-tapering-887a@gregkh>
References: <20261123223138.1165-1-atharvatiwarilinuxdev@gmail.com>
 <20261130085201.1233-1-atharvatiwarilinuxdev@gmail.com>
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
In-Reply-To: <20261130085201.1233-1-atharvatiwarilinuxdev@gmail.com>

On Mon, Nov 30, 2026 at 03:52:01AM -0500, Atharva Tiwari wrote:
> Hi,
> 
> Can I get an update on this, please?

I see no context here.  What email client are you using that strips all
previous text and yet does a "reply to"?
