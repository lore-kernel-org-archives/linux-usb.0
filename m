Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157812;
	b=VldmUkABZwNBQbfnN6SG/N/IQNrkZ108TTYPze+qBRtGo8S79N715XFTJIbGQIOJWmT8
	 g0sEVwkOP9rfmDalDh/38/CskwxjWzyWXwOPqWlyn4MuIatNMyUdBq0YNU5lYE7YEqs2M
	 uwFFKmqc/AoS4lMb9cJ4YmeMANMVNX/62M26g5DbeCplrdUM+dhll5FUrkzoa2AJ8xpu+
	 g0ES3wbKaczeXb83JNdP8zkg+L5NU0vLM43klDzwSPKZ/Xyl2h0uTbIYF8jU8gLWYRUm9
	 P4wGWUosB+t7344rSEHhGR4QxIsf6OsxPe8y0Y+ocwpP6profTqKnG48+v2CAIK2fMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=v4KcyPY5XAG5BjvdlzVX0s4nmKXQpLWrWpC+SZsKscY=;
	b=K0Xq6dNibyrchVR4NaUZ2GGZaB0EAOUGQnUa11dShYnVdjhzLXM7a65EXGYlw/Z3pD5w
	 X3cavALRI5o3ci7ZgfDI43GJE69eMzKLgzfPAZXzD6xY1SZLgmwL/kJMTRFXt5mDAtpbc
	 aT9MppHlit8DwX+pyPBDCC3iYrMY82252woi3n0KoEnAX3aKvM8NAWXzZ5E0Qvtqxr5gN
	 b0openn3l1kdYAeCwgxGCqBq0C1XRQBuPuLu5/6F1Y9kQ+X2QcfhP+/52OUTJAAl0Qd6+
	 P5r6KYipXDRFP0RbVD344oSdxjr4zJfkLHec1dZEPh9+xu7bBncV9JqiZPnXXquG7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b="jtcz/P8N";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DA2606A32F
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 20:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DA2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=jtcz/P8N
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-536717a4d83so101973751cf.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 12:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796157811; x=1796762611; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v4KcyPY5XAG5BjvdlzVX0s4nmKXQpLWrWpC+SZsKscY=;
        b=jtcz/P8NwCwR7e4uQ6OLPcnXQitEoQmJnPcKkIAJXBTZlS1DcB4YxKu3xfGwieL8gz
         DqB9hduRY3XaYt5eaYc0zZjuikgGXkDFdEI8x7SkFL/oQCJ0vyCo3oK5KZwwak0hp2gH
         VyKOAz/ge5dsQQ4PrUlM4LIPB0f5CHhnFfG9dLhvyleUBy68To/6jkE2Qp6h0lMreLMj
         ve4iOkoCe4oQE4zI4Z1bIPGzELryyuHdpAwb51j46uhGEdPn8NjZJdm9I52WajLX4isx
         bY8LwT0sdJaXr9vbGYX43l9b5w6TNmn6boAB2nMq/xTdzMWhK7rAkYpx/nFjMrgz0+p2
         dSfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157811; x=1796762611;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v4KcyPY5XAG5BjvdlzVX0s4nmKXQpLWrWpC+SZsKscY=;
        b=249+PmcC7VS0wxUcCIrlWo0TMh5gtp+QC7QrLnP3cErdz+V/fkHxlTWVKe0qjQRRP4
         aZzXM+G/FbEQ5xSrkwbq8ULZnJOzKw9DKWYIMKCrX6xF0tdsrinePq+zmJS0Epf7lLzL
         Tq/BXxdy5A+AuCk0hc7U3HrUzX2xZvWQe9kl7QBhv+jIfxjx3iJBr5MyCLxheco6E8Pc
         KY6/O2HBgt+/IKVZ2Oj36hkxy/n+L+xUDgPDPp+gdgPclrjBdnwDPexnTmuyAaESzZps
         bhIGr+h1n2zPz0Krn2b6RuU8HnGkzqJj7UT5b/RHWYXGufUZPlskdoA0NVfR/I7zrSHG
         pa2Q==
X-Forwarded-Encrypted: i=1; AL+hErHg6f+M/tVRAc36J4tGM9AAqwTkCtCzmwC5fT2MUc2shcB+SpMp9Hmq/YcDdin5OAnjhZ1cTnPHG8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cj/k0mPwqjvVZWw879N9bq0294YnViljEP8JkbtsryQmhUo/W
	G+yib7DmL0lujgsDGqxLShCed9ieWBMOK4ob0gY2oqCRc+TBVDdrzdF1diGf8wFfrQ==
X-Gm-Gg: AZFdTZcRZM4UIZ5Bzf8JkfBVnFJdxDzKsqP2hx99Qt/oa+72DdZCxEku6+P77gJXo4p
	niHLPXVMXtJoGEmjBTq8H4rFw36fRtoz2ZFc5C4flQzw1BXzgyTWT1b1ThohpzUMLxd6LrL02pE
	3YKKp9fI7YRMBv/QM+ziVoNcmYuqTkX1vBubQxgrdd9yHlIAsnUOSql/3pR0SB8SO3u63q7hGfd
	ITPCiX3pRLe6StyB8+5LNZk5X0tdPH4z4CQb+iK4Jkag3HabvTC4hxRodMpVJbaotwM9yDWYAr+
	7QGuXUpB2p9p+jPrCqZkAVz6HLkfzMxIS7Iw8/MulxLrDZVlCPsmNlfoEe4y+RQVjCNVdkcKo9U
	s0+1oy2nPlbD8921AstiN9cUmtDrYL/eNx3pUG1vAIMS0Z5lvUGfsL4Ug8U2WYVUcPZviyns3To
	nxiMh+7zA3mnnE3Te7cJtQRSKbyvFY3pvJvUJxXGXqq2ekKbrDopc3bQ+ixe2Noh/vIKZrqTaxa
	toTFZF7S24s9FVkmMqXGWYiJTWfCuMGT4ZTVKVNidD+zhOBaumYd1A8OY17Kh9+q/+pjAccPCqj
	CjFEKcuA7+oSNoLX+C27/S+vIqy4
X-Received: by 2002:a05:6214:d84:b0:921:3446:7a2e with SMTP id 6a1803df08f44-92134a39cabmr711173636d6.16.1796157810614;
        Tue, 01 Dec 2026 12:43:30 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349d383asm331217736d6.22.2026.12.01.12.43.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:43:30 -0800 (PST)
Date: Tue, 1 Dec 2026 15:43:27 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Artem Dinaburg <artem@trailofbits.com>
Cc: mathias.nyman@intel.com, gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: xhci: reject bulk transfers beyond mapped
 scatterlists
Message-ID: <c6093548-fa5e-4869-8847-68f00eae4607@rowland.harvard.edu>
References: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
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
In-Reply-To: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>

On Tue, Dec 01, 2026 at 03:24:40PM -0500, Artem Dinaburg wrote:
> A bulk or interrupt URB can request more bytes than its mapped
> scatterlist covers. count_sg_trbs_needed() counts only the mapped
> entries, but xhci_queue_bulk_tx() queues TRBs until the requested length
> is reached. After the final entry it continues from the last DMA address
> and length, so the controller transfers data outside the mapping.
> 
> A USB device can cause this mismatch.
> 
> Reject the mismatch in the existing counting pass, before
> prepare_transfer() changes the ring. This also rejects an SG URB with no
> mapped entries.

Why are you trying to fix this by modifying the xhci-hcd driver?  In 
theory the same thing could happen to any HCD.

This possible error should be handled in the USB core, in 
usb_submit_urb().  That routine already has a section specifically for 
checking transfers that use scatter-gather; it's the perfect place to 
add your check.

Alan Stern
