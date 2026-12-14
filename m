Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278535;
	b=SIM7xvy0AhFIcg4uHmPQ+o6bo11bbbTIEA7EKBgvB0fubAkpZPsCN3LtRIffb/Gm/m/X
	 kBJVMjNoRO+0QKzrodVbeDXfVSenyt1cOeh6C7LuAnN/lBlrLqnMw+Ha0HCTrCdgLqKMv
	 MTzYptL81lcQoWcMUB4ayReczJlNrMpouB7zQpmkaJbexJLb8+ujilF8tGYCqWthhHWhR
	 dbRy2rp6o+Z4aszDYA1RNeT+8umXDzLMk3OZE7TRAaoWFK7wVju9yaylWJgSz9KhnFGgt
	 A326YZsAATlCvxZd8xibX+s1iVxW7ZkSy9fgfEYt3GtTn6ChAQcYbFCoSqO9j2P1hKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To;
	bh=wsOa7z7gOlPQIlODs9phZB8yvbhlXGdoO9OLG0A0UDI=;
	b=Q07x8X0ia7d1emf44iiOtCsNzcNbLpStKW0ktb4cdn8Z24mkB80mk3FrI0EYTnvGv6Rz
	 XnbgHdhGUXYLG514XjKWubcfkqApxxNMhgP0q9LI7kl4VeAlDhhtfuH1KMDO3iFbjMxZo
	 2Qp62pR7U742tsWyVyRjYHBVRTZiEnKDgv3JqWB6lhkjAZC6xX8N1GtW+pApwU2vb03+a
	 32jlsn6NnrzMv8Gzm9Xc+jnj/WcqRB92KUMjg8DlxKUPSZ3GjuNCsq3Z9VnrtMU5316ng
	 jAj8IL64K+RjHl4YilE38EkKWGHe5/NyY0aIlNrGLaZbPJoJMi929xfMIdFI9jK/uag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FtsDAIDa;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26CE606A321
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 20:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=FtsDAIDa
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so2379620f8f.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 12:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797278533; x=1797883333; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wsOa7z7gOlPQIlODs9phZB8yvbhlXGdoO9OLG0A0UDI=;
        b=FtsDAIDa6PwTLQEq1QSRYVtTtJtSjnwYU6pcqJwNKl7QOKkeUhcsLDX4O0MEamgalT
         NKFSBqY2/VaZB9eACy5fIe9PgEeyb8JBfdN31KUFCttcbhqB64XWat4qp4qufqd0ccod
         irsAsKtCj95xyhmRYewutCFteSmlYSoYoa2eFA3Lsz5bCl/Ofk0PrMBT1X3eQlMFbqYX
         yBE2VqOHjo5jFL/XUJCmsmo2mzhY2baXecEfiv5ZIx7lwplCXeNnUJDa81WvsZzctqbZ
         2RTAcn2Lrv2NjwdUwishNWhbsEd8dsD/l6BU8b9YlYs14fdmDQxbZxgH1DXBAtxfYbQb
         aaPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278533; x=1797883333;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wsOa7z7gOlPQIlODs9phZB8yvbhlXGdoO9OLG0A0UDI=;
        b=a76JtqyuKFvUvJO+1MwLB6C1dr+PJBNp5qv9kOREjVTEs5oyJKwv8IvBWJBTQIEtvO
         xKtGZTpxnQqTi4upTfXRNnyea1bawrbe15PpCoQ2E9IbNjn67aXLbZ3hWnjDDtac41aN
         I/aWtaACaRPMD653dktz5Tlu7wyN/tzC5skgc6ebi3uPt7cyWLaT8iOnNDGOLpPKPICp
         W9m1akF018p8xIAmepLf3Mxuic///nzEnfBLi1wY9/KMLhbCAHYEb0PpbXKoiXnQhg4T
         Oae6L884hV/mUzV9yfX2Mwp7FbaOJlzmZcVCG+Zvka7QWbieT55oT7WLi9HCjkSH4VAD
         u97Q==
X-Gm-Message-State: AB4q+uHEOZ6d2qTe5XJwEY//3jD7dzzT6RiyY1oWHrEtPFR8n1p65Rr7
	XGdqIj01Ke9tlf2IlXLM+GtLfJve41S4TR7kkYkhOEO0Cpb7c6GpwE+M6YLzbTD1uXM=
X-Gm-Gg: AZFdTZebd7I776sP4gvqUPp4zRcwHgnaXdmk4CENQ49shKVgpUe11vvqLQhcBVqW4Ng
	ANfSc8QIKL/rOy3gYqLT6G9TpxQntZLKVwVZSQeNtfm+7Hj+hzq3mmD7xAlfeVR6Ed12Dg3VVR2
	4goN1hyRw7/DPnzUi1XPW3Bo7awYBNfu2hezEwfY1ufTg7Aug2UW21rn9qzJwGltscttWOVvUeJ
	wQ6EXuRfjdUxRPl9ZBeubRbyzNAv/QvemFZU6x2Ge5JnGJqx5r5bgECZP9c01ZA2CWAD5U0HCiN
	wX3+SEE/SdLQuSEwXjBB0IvYEemFXeQKDtWFCE/JlSx+OoL3Gfx9K8ZNY5NaT60yqmS1cKCheVv
	q859/UzCpFiF8xlTCwokf3L5mx4RXgc4+/rhuNHfBcF9AV3eXOddfGKIWPsXpAOjFH4pSYrQUl8
	oyUuAHttsWyMZ2S8T4YgkX0y532odMWn728qd0mUg1Zb5AKEzTdYqFfJC2uIL7/wwQ3vzBEVocT
	2O4H9yicgFXhRslvi32K0Ju3k/P3LD7cm3xg0Vws3yEHlDlIINdPKZqx1yciNWwzhE4/bNdpuGU
	FnPJsE+wngPDhP60KxSV/mRwiGwm/YGRrKgdTnuaeI7H6zuaeov4xXvoTm50C/fDsjJXmCzorNu
	lHsZuCzEaS/LXirNG1w==
X-Received: by 2002:a5d:5f82:0:b0:4e8:fa8c:7b77 with SMTP id ffacd0b85a97d-4e8fa8c7c75mr288769f8f.17.1797278533000;
        Mon, 14 Dec 2026 12:02:13 -0800 (PST)
Received: from ?IPV6:2001:a61:13d4:e501:6750:69cb:18bf:c623? ([2001:a61:13d4:e501:6750:69cb:18bf:c623])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90382677fsm103728f8f.14.2026.12.14.12.02.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:02:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------jiLErfgQUvtoFOa2G4IHcLus"
Message-ID: <3e2980ac-9920-41df-8868-94fe0b30e99c@suse.com>
Date: Mon, 14 Dec 2026 21:02:11 +0100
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
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
To: Andrew Hunter <andrew@hunter.camera>, Oliver Neukum <oneukum@suse.com>,
 michal.pecio@gmail.com
Cc: linux-usb@vger.kernel.org, linux-scsi@vger.kernel.org
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
 <0dc5d9a0-8b15-4d5f-8f01-78a71a281fb9@suse.com>
 <CDDAC087-0221-4273-8933-F244829BF8B7@hunter.camera>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <CDDAC087-0221-4273-8933-F244829BF8B7@hunter.camera>

This is a multi-part message in MIME format.
--------------jiLErfgQUvtoFOa2G4IHcLus
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10.12.26 19:37, Andrew Hunter wrote:

Hi,

I totally agree with your list.

> Possible mitigations for 11b0:a019:
> - keep non-data commands (TEST UNIT READY) from overlapping queued I/O
>    on this device, if that's feasible as a quirk

I think this would be the ultimate fix, possibly even the default
for UAS

> - IGNORE_UAS

last resort

> - a queue-depth cap of 3, which works around the trigger empirically
>    but is less targeted

I am attaching a patch that should do so. Could you test it?

	Regards
		Oliver

--------------jiLErfgQUvtoFOa2G4IHcLus
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-experimental-patch-limiting-qdepth-to-3.patch"
Content-Disposition: attachment;
 filename="0001-experimental-patch-limiting-qdepth-to-3.patch"
Content-Transfer-Encoding: base64

RnJvbSA0YWNjZTE5MTRiMGVkMTZmOWQxNGM3ODBmYzU0MTg3NThjNTU1NmYyIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBPbGl2ZXIgTmV1a3VtIDxvbmV1a3VtQHN1c2UuY29t
PgpEYXRlOiBNb24sIDE0IERlYyAyMDI2IDIwOjU1OjQ5ICswMTAwClN1YmplY3Q6IFtQQVRD
SF0gZXhwZXJpbWVudGFsIHBhdGNoIGxpbWl0aW5nIHFkZXB0aCB0byAzCgotLS0KIGRyaXZl
cnMvdXNiL3N0b3JhZ2UvdWFzLWRldGVjdC5oIHwgNCArKysrCiBkcml2ZXJzL3VzYi9zdG9y
YWdlL3Vhcy5jICAgICAgICB8IDIgKysKIGluY2x1ZGUvbGludXgvdXNiX3VzdWFsLmggICAg
ICAgIHwgMiArKwogMyBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKykKCmRpZmYgLS1n
aXQgYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy1kZXRlY3QuaCBiL2RyaXZlcnMvdXNiL3N0
b3JhZ2UvdWFzLWRldGVjdC5oCmluZGV4IDUyM2ExN2NmMGEzYy4uNjEwZGMyNWJmZWJkIDEw
MDY0NAotLS0gYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy1kZXRlY3QuaAorKysgYi9kcml2
ZXJzL3VzYi9zdG9yYWdlL3Vhcy1kZXRlY3QuaApAQCAtMTE4LDYgKzExOCwxMCBAQCBzdGF0
aWMgaW50IHVhc191c2VfdWFzX2RyaXZlcihzdHJ1Y3QgdXNiX2ludGVyZmFjZSAqaW50ZiwK
IAkJfQogCX0KIAorCWlmIChsZTE2X3RvX2NwdSh1ZGV2LT5kZXNjcmlwdG9yLmlkVmVuZG9y
KSA9PSAweDExYjAgJiYKKwkJCShsZTE2X3RvX2NwdSh1ZGV2LT5kZXNjcmlwdG9yLmlkUHJv
ZHVjdCkgPT0gMHhhMDE5KSkKKwkJCQlmbGFncyB8PSBVU19GTF9RREVQVEhfMzsKKwogCS8q
IEFsbCBTZWFnYXRlIGRpc2sgZW5jbG9zdXJlcyBoYXZlIGJyb2tlbiBBVEEgcGFzcy10aHJv
dWdoIHN1cHBvcnQgKi8KIAlpZiAobGUxNl90b19jcHUodWRldi0+ZGVzY3JpcHRvci5pZFZl
bmRvcikgPT0gMHgwYmMyKQogCQlmbGFncyB8PSBVU19GTF9OT19BVEFfMVg7CmRpZmYgLS1n
aXQgYS9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy5jIGIvZHJpdmVycy91c2Ivc3RvcmFnZS91
YXMuYwppbmRleCA4NjU1ZWRiZDY2YjEuLjBkMzQ5YjJjNGRjMCAxMDA2NDQKLS0tIGEvZHJp
dmVycy91c2Ivc3RvcmFnZS91YXMuYworKysgYi9kcml2ZXJzL3VzYi9zdG9yYWdlL3Vhcy5j
CkBAIC0xMDUxLDYgKzEwNTEsOCBAQCBzdGF0aWMgaW50IHVhc19wcm9iZShzdHJ1Y3QgdXNi
X2ludGVyZmFjZSAqaW50ZiwgY29uc3Qgc3RydWN0IHVzYl9kZXZpY2VfaWQgKmlkKQogCSAq
IDEgdGFnIHRvIGF2b2lkIG9mZiBieSBvbmUgZXJyb3JzIGluIHNvbWUgYnJpZGdlIGZpcm13
YXJlcwogCSAqLwogCXNob3N0LT5jYW5fcXVldWUgPSBkZXZpbmZvLT5xZGVwdGggLSAyOwor
CWlmIChkZXZpbmZvLT5mbGFncyAmIFVTX0ZMX1FERVBUSF8zKQorCQlzaG9zdC0+Y2FuX3F1
ZXVlID0gbWluX3QoaW50LCBzaG9zdC0+Y2FuX3F1ZXVlLCAzKTsKIAogCXVzYl9zZXRfaW50
ZmRhdGEoaW50Ziwgc2hvc3QpOwogCXJlc3VsdCA9IHNjc2lfYWRkX2hvc3Qoc2hvc3QsICZp
bnRmLT5kZXYpOwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9saW51eC91c2JfdXN1YWwuaCBiL2lu
Y2x1ZGUvbGludXgvdXNiX3VzdWFsLmgKaW5kZXggNzEyMzYzYzdhMmU4Li4zODIxYjE3YmQ5
ZTQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvbGludXgvdXNiX3VzdWFsLmgKKysrIGIvaW5jbHVk
ZS9saW51eC91c2JfdXN1YWwuaApAQCAtODgsNiArODgsOCBAQAogCQkvKiBDYW5ub3QgaGFu
ZGxlIFdSSVRFX1NBTUUgKi8JCQlcCiAJVVNfRkxBRyhTRU5TRV9BRlRFUl9TWU5DLCAweDgw
MDAwMDAwKQkJCVwKIAkJLyogRG8gUkVRVUVTVF9TRU5TRSBhZnRlciBTWU5DSFJPTklaRV9D
QUNIRSAqLwlcCisJVVNfRkxBRyhRREVQVEhfMywgMHgxMDAwMDAwMDBVTEwpCQkJXAorCQkv
KiBMaW1pdCBxZGVwdGggdG8gYXQgbW9zdCAzICovCQkJXAogCiAjZGVmaW5lIFVTX0ZMQUco
bmFtZSwgdmFsdWUpCVVTX0ZMXyMjbmFtZSA9IHZhbHVlICwKIGVudW0geyBVU19ET19BTExf
RkxBR1MgfTsKLS0gCjIuNTYuMQoK

--------------jiLErfgQUvtoFOa2G4IHcLus--
