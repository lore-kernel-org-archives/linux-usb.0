Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127117;
	b=uX9tilgW25+ciHslb1pWpl/ghy9ca6brw/AGY6yJEX3Ap1uyZHwWOQRIXd2sTPPZPQn3
	 DZgOTjJ41yHrvyWqBTYcJrRpwC2UbFwTYykW0c/htcdG2dTBUaxWRgZ3HRNWNNw/iMrL6
	 qhuAH8YNSNCgUD+xbzA84XZOckyWgXfXA6Ci4pwdnl8m6kHKXslcylO47aLTJjlLymiAQ
	 v3iu/q6Chgm+NLoUU41IW7IRDvWpqp0tqhZbzn06ClUE95OIoM01PwlY+9HvoBlLLseSy
	 EHQU9AjE9lkTQxotWQfrP9PQPPWEVVmgsxqukmVC1DsrlkmVhVFpx2LAgY3PDvAmxeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=X+CpW+58MPbBqOli1JPuattiGHLGGROXeAPTJhhIDNM=;
	b=iPXaJ35p/aXal1SDEh/jY02VLOQoxc3F5z4XBcJ0byrGrnj0dX5X33xn+YtnqHLPDIkA
	 sk+TeCs3uHg3ZFgjFubxLgOaJXtJwTJxb2av/0OUPgM57W1AuRA62zbQM0QH1Lez4tRIw
	 vySFAyYypDfWE31vovsUMOlmuXalpoouPurSLamkt0a5nGj+55QmOczWxawA++bK33rk9
	 4rDoQUOA7skBOW1aNuaN69W6Yzi0mkK28FS4iH5ib10QeX6MhfJlKzkXEPtRawOJ6zFVX
	 mfIDdjOeAPqnN6ymlwwINtcFWRZ9eMeBr4aKjjoB81Fb3xtnq6Klu1mQ53opBM2gBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=I2it1z8x;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2591E606A322
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 15:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2591E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=I2it1z8x
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-926613a5cf9so293846d6.2
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 07:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798127116; x=1798731916; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+CpW+58MPbBqOli1JPuattiGHLGGROXeAPTJhhIDNM=;
        b=I2it1z8xuaHhOZgTdQi0PNZ5grJ1nDktZk9oeT0Sp/NM4B87qbG4uzF/Yy97zH5pYM
         dACo91tH+CmQb22kVU7ZLy4XAAoAQ8rKDL8T250oKcQMHTwX3kEMihfwBbkQ050BJ7eY
         b3Zl+jutFpsGtmv2izDSuxnpVxq+d5RKF4JGWTFGUWHjlZDcBUJEkGJ7ngoHpTDrEQ+u
         SYE8e39HXxpP3QMHKup2afJFF3yne32HJgZ4Rjo3ozGPHJ7d2zE57yqS88V2JVZ3ElxV
         hSwuj0YwWxYk5Z0hc5xAbA6tv+3gY6Lxh3RImI4sCM0igOlZU+WusoMvLBP8UWA9OUm2
         yfrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127116; x=1798731916;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+CpW+58MPbBqOli1JPuattiGHLGGROXeAPTJhhIDNM=;
        b=as9w6MdNZjeT+0rnqVpxx3heUBUsFBIWMgkL9I8p6SnzPsJ9zoHbCEo/eOcr96DPKV
         8F3AlxDxmaDW8f+v0bvUdPYzhZ8ktOAwr1N8mT6HSEQFkSgyrRvB3uyFeeN1zjvbYGnm
         iEWBlO3xQK8gnlFjzFab6TKir3SY9ki45QnDd1tOv7klDwIttR2nFvzYPYz2pwqXRTF8
         1PO6G8CP1AaIeE3Xg/pt+inM1SAEdmiXRab3ydll4/dYz99S90r5pmz8XlUWgft1lUJB
         7erzLqC96XOw8C+3OfqYRUjSLBqyqyGPRLQsu61O8IawBZhBaDHxdeWktc+pCq/43T/4
         S09w==
X-Forwarded-Encrypted: i=1; AL+hErE+tsxu8VyBSg18OeQe0MH8Q5C4zQqkxLb0N/FqDm5ei6rjmCcQD6pVi75d9WvCvtiSNxkwCjHtOvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFirdwpKn9KM0AiAPvVB+TQAWVz05Fzn+8fGUGArUUseDlHrsWk
	3UU6fxMQR9+qY7PLMDjuTOzjGNHi63ZWcB+/6Mjk+NVWwg8eRDjWN06cbHTwJc9BQA==
X-Gm-Gg: AZFdTZf1Pre+psdoYPhDTA6YU9MdLBtqsbAHok5NFVqg2PTNn8o/UYRhFYtylCUtgce
	1Ot7ZbPfNFGQXFrqJhOMiQIho1ZXZhLgEV0hY231lupbEnfz8YCy2UVWs+adOa2pfX8EHSgln6A
	iFedYQUBoYYLLJpomRXSHgIOjXfAzLV/pFwwYgpUKwFS0exfGYWLGGpvre5GWDL/qQoo4I5FEGC
	fEhexRjickJ7aQbkLZcxPsj6ZR61FZEhkV1IHD4tC23S54wYK7uZHJZERuQCmvl+vV+o1AaQMU3
	QEpIaGTJofV0CxRh+UZGXlLyBwrxXyJmhmbGKgiHrFradw1e4nRDtFJjr8B3bQsy21WlmOiMRLq
	md4TOF4X/PlA59dP1VTWTHjrFHCYlVHINW936gHjuekKJNXVhCiZd2M2nAUeD1ljg8Gm9jfhqHA
	tOz9tNjxC3+TJxW7umOPBVqDDVromiFp2mjHb36mEIc1u8/WXHIyTU/kjbDEbfgWJhEAiOr0w0Q
	2h7kERDLZWHc76YY4OEDW1wkFAPwpxGWE/EjwEs4OOPDMlmFiMGcfc1TTbcAuiMfh7Nw+OEJiqq
	BshQliHc3uRu1ji2pDTdKqpFHOa8mi8gWfSnPPl8wBJzeICBiBV6Gxb7AvJPphoRh/6N2jRQ
X-Received: by 2002:a05:6214:240f:b0:924:8f7f:ea9a with SMTP id 6a1803df08f44-9249fe45a08mr181282216d6.21.1798127115792;
        Thu, 24 Dec 2026 07:45:15 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249e3907aesm77943776d6.45.2026.12.24.07.45.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:45:15 -0800 (PST)
Date: Thu, 24 Dec 2026 10:45:13 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: kayano050408@gmail.com
Cc: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+c73e1942197af9f54ca3@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v11 6/6] usb: gadget: gadgetfs: avoid writing through the
 const setup pointer
Message-ID: <e39a471b-ddcb-4d52-b780-a535ac085717@rowland.harvard.edu>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
 <20261212-gadgetfs-ep0-v11-6-a3b194680dd5@gmail.com>
 <a542aae9-1cd1-4333-a9ad-76f1dc4bcedf@rowland.harvard.edu>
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
In-Reply-To: <a542aae9-1cd1-4333-a9ad-76f1dc4bcedf@rowland.harvard.edu>

On Thu, Dec 24, 2026 at 10:43:45AM -0500, Alan Stern wrote:
> Now that I've gone through the entire series, one thing sticks out: 
> Patch 2/6 (always allocate a separate buffer for control-IN data) is (or 
> maybe I should say, could be) rendered unnecessary by the later patch 
> 5/6.  Consider dropping it.
--^

Oops, I meant 4/6.  Sorry.

Alan Stern
