Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615480;
	b=kTUejnPqj1d0/OXxjaKiTNCGdXKr4rd6uA8kOv/ocihONPUV7JxoXNbT80LuQotN39jo
	 w6vKmqlNO09X5HPDroCy4w+l6cmUT3KKsY3LIhPtQNprRPk9iBAXGeNt87GjnKOQ6haKW
	 MXbFUwL7sApUeFaLenx39QyWNVGFF+KS6KZ6PH5KQZSUp8SCmPAPoCxcNfg2yHkKgaYJL
	 VlkvnA6X7Dw29SUasoOh+bf5JfeghusUubHZkb9FoCg8WGF3IXgPsgdKD/j/9KewId7jA
	 P0VffxsIx+whGDgPczScp/fri4uq1tOxpIGx3RhPEeXg8EpR+DXfIxZi8Hy3CxcaPuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=FW443vcYbWm5IE1nYkVWrmcXfOKmJEk6DqXlmT+vY2k=;
	b=cYAefCtf/tuQGh7eg0Zki0r/jhcN/9oa98BM3MKoiTwaoUscy5NZukzRkAdDZEtQFv+f
	 kVPQolDsF8pRu88hzqdtNT3Alc+2HYq6SZLKp5CgS6GKFPSsZE/sk7DHrelMg/j9vFvCW
	 UCXpsNFn8pRfZ75svfcRMvp6+bnoqQxetne7fm6whfWm6TqVrBHRdCwCcPrMLA5I4qEZ8
	 hajfJdTzj5qfLl8x7G8FC2kDGaKBzSnZJCqoJ2BH/reqxzgmTyc2iWylTCHPmUIdUWmNU
	 hc+4nmtxD8w+2AwBGc2bX8EMFelzeCTPEUsEKQ3wGJCgG5Ljl8m09qDjcsM/FE38LGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yno6ppN+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E10606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 17:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E10606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yno6ppN+
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2560606a12.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:37:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615478; cv=none;
        d=google.com; s=arc-20260327;
        b=GG5/G/v2OM0jWJlYLhQI2S/w/E1ssA4b3r1//Tio/6+oICqOAVd/S9RkvLZtfqAhwv
         DXYIu2BSC3TcJBnUGFKK56mZO368dfsJ7NeVuX1PbQgLCkYi73hAAfXVNNJWZDJyjTz4
         vzOOQiiSPSHuD78/PEgQ1DWePkr0/fUHj5Hz8VN9pJ8JyTfXi7za3cXFQMwehacZEZL6
         PQGdxoP92Mr4P3Op/K/mBWrASZZLyjD1byQZpjYzh1zJAj/qdmm6Mr6hyEIo0/fr4cb+
         zR3KYCvqv8rAIoUuifj1nQxY0D3MlSUKDzrysi16MIVogMD16vhh3HpD17Gw2hLQEC1N
         4FHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=FW443vcYbWm5IE1nYkVWrmcXfOKmJEk6DqXlmT+vY2k=;
        fh=y0mDstsnmrQ++WVv+G4WprU/ezQeBLb9Akl0qlPc7lM=;
        b=GzDvSgZsI87pjlFReEwE2zPr6pJGCGWxUI+Tnju5nO5UkxMVF3wxweBD1ALtbKAtP5
         pB/d9ZZILuZcq3qQyB89YFzQebPhkqQ3pelz2G827elHTGMtwLwFav0TFMlaCA23IXek
         4CZXwrfJzdBkeGoNsU7gpnbSyvxDZKf8AbSS1IYK989njidiaXIj2BmfMrMs1XheBmN9
         p8g85R0Fm2sjzFh+45B9fXunqPLCev2b9cVscvCwWm2GTNsp/64kvtoTmJmjX1HdEROZ
         kYoju74VpbVh77fzLAZaamk9XBFf5DlJaJlYxoxXY8MEM37Zd1DPvMcyxvsNYrgtec+N
         O5eQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615478; x=1798220278; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FW443vcYbWm5IE1nYkVWrmcXfOKmJEk6DqXlmT+vY2k=;
        b=yno6ppN+fQPuk9cROkc6J8kCU2cRyHIFJOUsbdTjvnUzM1tc45Tl5x9ls5mkHop9gi
         KmBItzcjarTcwAhmgxaQxjamGACBJgaB4lncHns4eiXo8HCJE35CS/wzZhWBh+Spqs1A
         rIA0Zk/xud1x7f+qFucu0n89/6pr7XZYAX/kf07n5kM9NbP5yql6AzNYartMjqYU6cJb
         caAlSN1oO/ikqnkesV6hCpUnRMYsj3Z+FLbFYTAEkup7wX0lMvU85z9a9C1vrbplcpFy
         wyvOriJONXzl92yyM98ISyBORsP6mb9eDcNorcfaMlw37vBHGYFYpUTZXU7v/trwijV8
         u2DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615478; x=1798220278;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FW443vcYbWm5IE1nYkVWrmcXfOKmJEk6DqXlmT+vY2k=;
        b=wPtW0TY3IZYNfPlqoEcY8DRlpohh6GyRpHcFc8bJHGEBfwyL8gU1p88atnGC4XV//P
         84KrKqQz3j4cAvIBlOOZXJiOQUJ1sSjKYH9SNx0QRVgqMIJhGgI7gHQLqaOCuRnEJLC8
         BeYFtj+ZzBcHcbCg9L9ZXqsVMDW2nSyHL/qpDQxbdb4eQepuFN7UIauX6NStjV+mSfM/
         ZMi6ezMxw7sBssmZ1kRkOooSZdLJ5rbUjqf3zDkSa2vF0XEkZyal6IgheEzUuw+ILRUr
         +Br3DwmKu9k1yRjq6APrSvUcqs2ix9JPPqMyxswWIJjJubVSjZd3UoAflp/MjcmueJX5
         V85g==
X-Gm-Message-State: AB4q+uFx0pgooD4Yt+ZPNmI5GNybDwBZ2XT8T5RhMnFZ/88aIz+shCR2
	hS7hSwmBg1pqns+BSdrOTsKtGsYAkFuZ8vHcAYds2vdO+ENyKGbniAofdj9F7f6pUP+1HO9WqjH
	+IKLxq8WWsRKB8JYII0nkpz0NufQq9Gc=
X-Gm-Gg: AZFdTZcd7Kq6Xvr/vJKSdffHbEzSzQG3ZizVy0kZzmEuevR/rteWjvw57meBIQvv5SO
	tXs/J5NBXT+jbtGeVtty1kh4xzI+5e3MfM/Ejo2XlpoCY0gRpjge+mfl6dlMlPqw6jaCzuEhw07
	Z8f807c9I67lw2E3bxGc/9CxSpEYQ1hIvViuT/SxVT4woVJ98YUw7hqRan0zCl/74IuNhAxYHwd
	b0LVzWKkvdkczIZe4wWcgzR9IHFZunmYphGtDHQf24Onlxg/DRIYWLJ8xyjgNFW5V4+hqc8pdMk
	Vh+Fo7wiFYf2Dcw+i4JvayI6Isa4iIbTd6a25FME4xWtjJncN2dKMdjazOnriBOh/OE67+T3RTA
	7BViDvCqLw+ciaOmohOeraMsbWnlJI279Ku82FRo4PYnJJuyA6N5n9M8HKGY9Z3Bzw6jGmhJBqS
	OUznBY24ssYLGPYvWqzrlZ0XS2h3BBOJ3VCQI=
X-Received: by 2002:a05:6402:50cf:b0:6ba:128d:24c with SMTP id
 4fb4d7f45d1cf-6ccb0239747mr1965936a12.34.1797615478523; Fri, 18 Dec 2026
 09:37:58 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Serhii Pylypchuk <sergiydjan@gmail.com>
Date: Fri, 18 Dec 2026 18:37:45 +0100
X-Gm-Features: Aa3M54o3GBlA30FV7ddueXq9ijByxmF7KuK1mYlyqMhuCtyQDJFS2FCTnd5y-Wk
Message-ID: <CAM6ZSYw+EmJFikjGGbYS6etUXn+wyAjiP4mnMbGgxO+jrUewiw@mail.gmail.com>
Subject: [BUG] usb: dwc2: hcd_ddma: missing dma_mapping_error() and direction
 mismatch in dwc2_desc_list_alloc()
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi, sorry if it is a duplicate, the first email was filtered out.

While auditing drivers/usb/dwc2/hcd_ddma.c on mainline (commit 93204efc9),
I found two DMA API issues in dwc2_desc_list_alloc() / dwc2_desc_list_free():

  drivers/usb/dwc2/hcd_ddma.c:76-88:
      qh->desc_list_dma = dma_map_single(hsotg->dev, qh->desc_list,
                                         qh->desc_list_sz,
                                         DMA_TO_DEVICE);

      qh->n_bytes = kzalloc_objs(u32, dwc2_max_desc_num(qh), flags);
      if (!qh->n_bytes) {
          dma_unmap_single(hsotg->dev, qh->desc_list_dma,
                           qh->desc_list_sz,
                           DMA_FROM_DEVICE);
          kmem_cache_free(desc_cache, qh->desc_list);
          qh->desc_list = NULL;
          return -ENOMEM;
      }

  drivers/usb/dwc2/hcd_ddma.c:103-106:
      dma_unmap_single(hsotg->dev, qh->desc_list_dma,
                       qh->desc_list_sz, DMA_FROM_DEVICE);

1. The return value of dma_map_single() at line 76 is never checked with
   dma_mapping_error(hsotg->dev, qh->desc_list_dma), so a failed mapping
   can leave DMA_MAPPING_ERROR in qh->desc_list_dma (and pass it to
   dma_unmap_single() if qh->n_bytes allocation fails).
2. qh->desc_list is mapped with DMA_TO_DEVICE (line 78) but unmapped with
   DMA_FROM_DEVICE both on the error path (line 84) and in
   dwc2_desc_list_free() (line 105). Since the controller also writes back
   descriptor status fields, should both map and unmap use
   DMA_BIDIRECTIONAL (or match DMA_TO_DEVICE consistently)?

(Found via a local static analysis tool; not tested on hardware.)

Best regards,
Serhii Pylypchuk
