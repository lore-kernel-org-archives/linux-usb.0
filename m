Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478183;
	b=E8uIdFmRYKVAmy2w5NNiP1O1YFhsS+aWDUp0+C3aGEkuDyO0/vs5cMS+jG+yvAML/jlx
	 UdcTIHer34AMMCkkqcrUfpUzYTmlyQ+faA17BK6NQBn1Z1fzvIUP4Ipkxq4ohyZB9jriZ
	 sq7yC7o3CMX5sEKiXY5gYcoe/deXvmhuESDioj3jjnXVUCYi5mQLjbZjX0fVJruFwuicC
	 oJnILtSctKob9gTQzRSB353WJTC7+8KiDLSosWZpJVyQeVgij5/ra3K6c7zzAXcA+Adp4
	 qg2P7slGgS46CrJchwpTKjBrg7cJCB0iT3MqHFVrFgHa2jWWK68utinltl/rzHZ3/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To;
	bh=cmG1pB1eesuBpYSbFjPsBfc4b06LU1KH082hHD/mxAk=;
	b=VoUHWfPDSunfuu+BF47jC20MWimAT5zwi1qHWPBplcM48Tgec2sARSWp/BTj1e2ZYP0h
	 YBT7SLv1hJgIIvgZ7fw9jNSAcPSHzV85V/Xgx2/H3MIS5egInujPgKAF9MKFGigZva5sO
	 8pmkQswwcKXHnAC/SUlGZWu68IsoZyznmElXRHD+vJXhcNK2DcbpoCakwCN4wVik28KFf
	 2iqoMesH5TNFdUYtDpXsxB4hJk77JcfDV9BDvox8DNpZcq0Squ6+GwAjtVJTe5c/Qhik8
	 835yJ/AtFziKYfwiL++9ovmTD3TwZ7PsvKKfmZx4eujgR7IiGAzyaU3rgYbcZGQW38w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OrUcCgMg;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07795606A68C
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 17:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07795606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OrUcCgMg
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1949834f8f.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 09:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798478181; x=1799082981; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cmG1pB1eesuBpYSbFjPsBfc4b06LU1KH082hHD/mxAk=;
        b=OrUcCgMgJbo2q7yyF3I/Y/MUzzKtejJ7BbWXmDIHjBvmMSqgerz+F0gZIfdF5o/yj3
         hrCRM+b5mjLg/UHfouvbr0zMChyOMv592VNjknKtOqM7FnpnybdTsN1F5P60MjkuOUfF
         /9pjmNeIVxX3Am0tsUmmC5BHp7Ens+JA8ee6vu5tt44ObGTQMtxJWF+Zh/8SVu75zIxR
         8lqdT4Z7MRMpA+2Jj13CUWAE3mv9fM7SSiAdTIg+/DlotgfxWmOJ8IBj1eRtZ2Jd6LTo
         umPfblv4rowZCrtdHEjBPEVIb1jOvO4Z+S7jX/cqD2Z7Z8Q6iA42YEEjFfZMYlt7Y3y8
         7fxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478181; x=1799082981;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cmG1pB1eesuBpYSbFjPsBfc4b06LU1KH082hHD/mxAk=;
        b=m+1TG65I+kIVhCjxRjGCeoTaf642MrIBCG+8hSMis05bV8n7vrxQvNuDoEtnYQQSeN
         Q9kygA6MUmbjTUZBOkQcM4wzD+0zOv4XSq5spxJsW3M5d8CxyJPAUTE5cTqF7ebAqKE0
         frfQ2d5l/TH4NgduWRbXQA/xtK5U/smROt79Sb8KIuB5Myxk3tGPWvExlN6g2bVN7wLS
         Efj7i1PwNFxjIKwuEejRMRRj9ldeFB7Z8uLHIJrlUywcUgd3iCKOP+FV2ywH/J/4lgoX
         lCVnVSZf5t9lKRmSDU7+wVV6ge7mzbp0gS4dOjPNfu7nx2hNrB+ACz8oAn0oDUjd7ebN
         VRoA==
X-Gm-Message-State: AB4q+uGFyuDqxIrhIKsR2t3SmZxH3ppJkfK8FJbCOfj+CV2uGjmvjNj2
	JPbCS6moEg9ZI3UGaQwQCJeEfYu6mKATua0uRPHgS1bfRbZA5ygGxR77PJl9/cEekr4=
X-Gm-Gg: AZFdTZceYLU0+6BtI9A7bsrBgS0syx5zqMyfktXJC2gr+q1V22C6/m/dBQcAjBHgN3H
	/9OQBLdhdE1IsbOVpD1IwXMgdK4LmCPdAXtHbfFWOY6YxPFFPcEdX5rapBHnMvlgWRqfG0NQJMv
	07sYjSTQup7Ns5FR7UB5l2c5eWMx0kD3iMeFViEMJYTcvjJknP+Oqt/1tZO+NP3ytvCGf1O2EtN
	zx+WGZnxyIIfBtBic6ak87Z9wwgL1Bay07CACAMq3BJBAfCHuQcKaKrVLyAN4Qs3WenNXmPdlGc
	zFe7DFgVQqRotR1upankiif8dsnTB0CO8voFaLKjFu4t2XmzjDomw380HyanrS6S3wxEgpslObv
	cbjpzY6ZeauXLSPAhHaoBt+EgEt4jHgXzlgjqSAnm0WKamC23hTFu6Q1lpqtVzm9yc2bcpgc0ff
	sUn1qNrShNEWYy4+LJCQ8y125nZXUKM45fWV31dM/u1Wx+yCi5er30ztNOqK0wJHzqHw1a4LhkJ
	vLgp/l0c9NDHzy5wq0FK+i2Y028X9T3FZ4LxkZZfvw2sBSiy3Ji4q82PQJ6YZqpuHdPw/nQaftV
	MLFp66GWerhT99LAIf/Jcol9MY7bnrEiMz0MqNxxzB5puIDUBUTVGjwHKJX6rtsUUSCxzy/Htov
	96tV9f1ckR7W0ejE=
X-Received: by 2002:a05:6000:18a7:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eff7a226demr39353097f8f.10.1798478181440;
        Mon, 28 Dec 2026 09:16:21 -0800 (PST)
Received: from ?IPV6:2001:a61:13b3:ff01:4cf6:46e:604a:bac2? ([2001:a61:13b3:ff01:4cf6:46e:604a:bac2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm53627183f8f.24.2026.12.28.09.16.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 09:16:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------q1Y61FxqApycnQ4walRYMD5H"
Message-ID: <5b2059b7-1ddd-413a-a436-034640f25bf2@suse.com>
Date: Mon, 28 Dec 2026 18:16:19 +0100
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
Subject: Re: [usb-storage] [PATCH] usb: storage: Ignore UAS driver for SanDisk
 3.2Gen1 storage device
To: Tom Hu <huxiaoying@kylinos.cn>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Alan Stern <stern@rowland.harvard.edu>
Cc: linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
 Oliver Neukum <oneukum@suse.com>, linux-scsi@vger.kernel.org,
 Hans de Goede <hdegoede@redhat.com>
References: <20261223032408.919843-1-huxiaoying@kylinos.cn>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261223032408.919843-1-huxiaoying@kylinos.cn>

This is a multi-part message in MIME format.
--------------q1Y61FxqApycnQ4walRYMD5H
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23.12.26 04:24, Tom Hu wrote:
> The SanDisk 3.2Gen1 flash drive (0781:55a3) intermittently fails to
> enumerate after a warm reboot when bound to the uas driver. When this
> happens, the device behind the VL817 USB 3.0 hub (2-1.2) times out on
> the xHCI Address Device command and is eventually left unenumerated:
Hi,

thank you for your effort. I am afraid at the time you made
the patch nothing better was available. But in this case the patch
seems to overkill.

Could you test the attached patch?

	Regards
		Oliver

--------------q1Y61FxqApycnQ4walRYMD5H
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-usb-storage-uas-introduce-US_FL_NORETURN.patch"
Content-Disposition: attachment;
 filename="0001-usb-storage-uas-introduce-US_FL_NORETURN.patch"
Content-Transfer-Encoding: base64

RnJvbSBhMTFhOWQ3ZjM4YWQyYmM2NzE3Y2RlODdhNjYwODdkYzliMDA5ZmJhIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBPbGl2ZXIgTmV1a3VtIDxvbmV1a3VtQHN1c2UuY29t
PgpEYXRlOiBNb24sIDI4IERlYyAyMDI2IDE4OjEwOjI3ICswMTAwClN1YmplY3Q6IFtQQVRD
SF0gdXNiOiBzdG9yYWdlOiB1YXM6IGludHJvZHVjZSBVU19GTF9OT1JFVFVSTgoKU29tZSBk
ZXZpY2VzIGRvIG5vdCBwZXJmb3JtIGNvcnJlY3RseSBhZnRlciBiZWluZyByZXR1cm5lZAp0
byB0aGUgcGxhaW4gdXNiLXN0b3JhZ2Ugc2V0dGluZy4KRGlzYmxpbmcgVUFTIGZvciB0aGlz
IHJlYXNvbiBpcyBvdmVya2lsbC4KV2UganVzdCBkb24ndCBnbyBiYWNrIHRvIHN0b3JhZ2Uu
CgpTaWduZWQtb2YtYnk6IE9saXZlciBOZXVrdW0gPG9uZXVrdW1Ac3VzZS5jb20+Ci0tLQog
ZHJpdmVycy91c2Ivc3RvcmFnZS91YXMuYyAgICAgICAgIHwgNCArKysrCiBkcml2ZXJzL3Vz
Yi9zdG9yYWdlL3VudXN1YWxfdWFzLmggfCAyICstCiBpbmNsdWRlL2xpbnV4L3VzYl91c3Vh
bC5oICAgICAgICAgfCAyICsrCiAzIGZpbGVzIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwg
MSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL3N0b3JhZ2UvdWFzLmMg
Yi9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy5jCmluZGV4IDBkMzQ5YjJjNGRjMC4uNWU5N2Yz
NzBhM2ZiIDEwMDY0NAotLS0gYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy5jCisrKyBiL2Ry
aXZlcnMvdXNiL3N0b3JhZ2UvdWFzLmMKQEAgLTEyNTQsOSArMTI1NCwxMyBAQCBzdGF0aWMg
dm9pZCB1YXNfc2h1dGRvd24oc3RydWN0IHVzYl9pbnRlcmZhY2UgKmludGYpCiAJaWYgKHN5
c3RlbV9zdGF0ZSAhPSBTWVNURU1fUkVTVEFSVCkKIAkJcmV0dXJuOwogCisJaWYgKGRldmlu
Zm8tPmZsYWdzICYgVVNfRkxfTk9SRVRVUk4pCisJCWdvdG8gc2tpcDsKKwogCWRldmluZm8t
PnNodXRkb3duID0gMTsKIAl1YXNfZnJlZV9zdHJlYW1zKGRldmluZm8pOwogCXVzYl9zZXRf
aW50ZXJmYWNlKHVkZXYsIGludGYtPmFsdHNldHRpbmdbMF0uZGVzYy5iSW50ZXJmYWNlTnVt
YmVyLCAwKTsKK3NraXA6CiAJdXNiX3Jlc2V0X2RldmljZSh1ZGV2KTsKIH0KIApkaWZmIC0t
Z2l0IGEvZHJpdmVycy91c2Ivc3RvcmFnZS91bnVzdWFsX3Vhcy5oIGIvZHJpdmVycy91c2Iv
c3RvcmFnZS91bnVzdWFsX3Vhcy5oCmluZGV4IGQ2Zjg2ZDVkYjNiZi4uYmQ5NDE0Zjc4YzE1
IDEwMDY0NAotLS0gYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3VudXN1YWxfdWFzLmgKKysrIGIv
ZHJpdmVycy91c2Ivc3RvcmFnZS91bnVzdWFsX3Vhcy5oCkBAIC01Nyw3ICs1Nyw3IEBAIFVO
VVNVQUxfREVWKDB4MDc4MSwgMHg1NWU4LCAweDAwMDAsIDB4OTk5OSwKIAkJIlNhbkRpc2si
LAogCQkiIiwKIAkJVVNCX1NDX0RFVklDRSwgVVNCX1BSX0RFVklDRSwgTlVMTCwKLQkJVVNf
RkxfSUdOT1JFX1VBUyksCisJCVVTX0ZMX05PUkVUVVJOKSwKIAogLyogUmVwb3J0ZWQtYnk6
IEhvbmdsaW5nIFplbmcgPHplbmdob25nbGluZ0BreWxpbm9zLmNuPiAqLwogVU5VU1VBTF9E
RVYoMHgwOTBjLCAweDIwMDAsIDB4MDAwMCwgMHg5OTk5LApkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9saW51eC91c2JfdXN1YWwuaCBiL2luY2x1ZGUvbGludXgvdXNiX3VzdWFsLmgKaW5kZXgg
MzgyMWIxN2JkOWU0Li5iMWM1OTExMjJlOTAgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvbGludXgv
dXNiX3VzdWFsLmgKKysrIGIvaW5jbHVkZS9saW51eC91c2JfdXN1YWwuaApAQCAtOTAsNiAr
OTAsOCBAQAogCQkvKiBEbyBSRVFVRVNUX1NFTlNFIGFmdGVyIFNZTkNIUk9OSVpFX0NBQ0hF
ICovCVwKIAlVU19GTEFHKFFERVBUSF8zLCAweDEwMDAwMDAwMFVMTCkJCQlcCiAJCS8qIExp
bWl0IHFkZXB0aCB0byBhdCBtb3N0IDMgKi8JCQlcCisJVVNfRkxBRyhOT1JFVFVSTiwgMHgy
MDAwMDAwMDBVTEwpCQkJXAorCQkvKiBDYW5ub3QgcmV0dXJuIHRvIHBsYWluIHN0b3JhZ2Ug
Ki8JCVwKIAogI2RlZmluZSBVU19GTEFHKG5hbWUsIHZhbHVlKQlVU19GTF8jI25hbWUgPSB2
YWx1ZSAsCiBlbnVtIHsgVVNfRE9fQUxMX0ZMQUdTIH07Ci0tIAoyLjU2LjEKCg==

--------------q1Y61FxqApycnQ4walRYMD5H--
