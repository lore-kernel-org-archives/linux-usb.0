Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152639;
	b=qQvfWKPQwMbiFz8aD2nDOai7LqqGXhWuSDZSwFf2NRy5q8FFhwFL+ZSK79tfP13PGGz/
	 ysZkVhcT6RgLbbc+3ji369zwlp97shuIWgewgbuwY/lSaP/jzVr9iowyhS6/SX22uWsjl
	 qckaLZ/JtsaAuBGRNhOLmyaMHR0X17avrdp3Ia2hdbNzgJlzO1Dxq73sleqT11cjQMhCI
	 8vybqTu/NcPhw71B7izexIsUVa5s1LMgJ9E/y5j69Y9gnACYBqSwKc6/i4pKMjAFaDrau
	 A+ZwSEUClGwT3yVcPASFSIWPyQbdnayb+tq6VtFYVSiYdeGvrbp2bZZZMf9pTiQHcrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152639;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=hTy+iq5Ikz8hz1gk/aAVU7+MhfQQQ8rIrVLfO7WXO+4=;
	b=XIjdQyVEVZoChurG08QHXca7tPvui4QCIippe0qqBudqsKAsqFxHJvq8S1GPk/5AiQXd
	 D6mkqlWVNyd6rUaNaGABs7jj4mYECxe8SqxS1RDUTPo5gAcMfNPJfEf11v56jk0laZ1aL
	 D/kU1Rv82/HYmWHB+EuAn9NdseMneixNvWPA8MKOCG7IE2Qu2lsebhujaLIHSwv10QUHK
	 23iHbabcL/iYMzjs9+2DF1mEHMLB0bJOOOe7c7wLNvPF2I9qrPT3vUaxPB7my78XKJ4ex
	 Ka7eg2g1k/rWccix1qF3k8KKM8L2O14CVCPOaVPyuZOxVvrBYpITF1BpoWJHFTD7vAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Qidwm4dE;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2685F606A32F
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 19:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2685F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Qidwm4dE
DKIM2-Signature:  i=1; m=1; t=1796152634;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:icc8TZZtPas+2+1SWUeD/p+sPADc
   Goc6PZuO9dvU1RbDQJ0uCg/GbPRNnyKxc8qmTiab8eB1rWEv9XFtX/NoEkv1bLgtPrzYgbUxeYx
   gOM2IRW5ExMJqE/Vxh+QouKX3BIxAa4E4YhI5zNkrzN2SQ80VqTEpUrjxkkhiKDQMg/UENnGLOH
   DtBvrh8UvfPqCG4hnjP89ZmeWQvyWYhnekA2fkrvMYO4Tp3jseRaS+a4byCmsZk6S4gCpRY4Mus
   3hG5kJXxQPTGLxW3f9cXtSLtwYt06jO1CzWcOLJsOR3jXTifEk7uc30DRwbMq+X0zFf066DIFrK
   uddpaX18HoxMPQ==;
Message-Instance:  m=1;
 h=sha256:
   WR2yXqONyAb1aSaEZZLueMeTYwkQ0vcvPONPYvLbwWk=:
   izBh/NdiQf9rZof8GuYOKDdwDNxhz71ec1aBKBJq/V4=,
  sha512:
   tyjwhTGyxRcngTtCpX1guzGVWRwBp9xyW7JvfWUVbt6uBNsjh76xfr5sACII1uV9fAJtrMkOMzjpsfHRa2krXg==:
   5t46ZKsiP/siUfRGulsvy9PVeLmoNcLQroxc/3qEHLODbw7shw60tHs93D+mCxn27R3ZHWM3MzybqOnfF0JEUQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796152634; x=1796757434; i=aloebbert@gmx.de;
	bh=hTy+iq5Ikz8hz1gk/aAVU7+MhfQQQ8rIrVLfO7WXO+4=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Qidwm4dEQ54xmQ0vrHTsc5ZYCjtt+ciX58jJYqpgmhkKBul/CjZqierk6aUNVOvZ
	 53NXY97Gxh7TnB/GK1dletOcw1vDBCtiYsdpZKN2PPrGJUu2lws9oiS1rWp2Zxsv6
	 AJ9XAeBT12+vdlTHQbpRJ4RwDsH6XtSqDhJo51dv01UACOt4zAAcJ4ZaUS8yBKMON
	 6dTxFJcrryvxq7k4jnKgT1sg6mREjKT/gGn5tLyJCg8F/uhVR4Jzf5rR8bvxKtBA7
	 QgHJWnU8t/G8JdO89AU7bAPzPgpcZpQCIW1RIz3eBUfAadvrtn604RF0czLnzxb/2
	 FRmwUBRe3wbwZ9jIYQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MA7GM-1xeY9D0YZe-00Fy0A; Tue, 01
 Dec 2026 20:17:13 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Mario Limonciello <superm1@kernel.org>
Cc: linux-usb@vger.kernel.org
Subject:
 Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel after
 resume on Ryzen 8700G (7.4-rc4)
Date: Tue, 01 Dec 2026 20:17:12 +0100
Message-ID: <f0s1LFlpRC-3qBMJpJGffw@gmx.de>
In-Reply-To: <286e5547-70f8-4275-9777-1a723dbcb388@kernel.org>
References:
 <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <jU4MgKwjSN-5DTiSBlBysA@gmx.de>
 <286e5547-70f8-4275-9777-1a723dbcb388@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPartbO8u4rJJRHiGxwpdarZOMw"
Content-Transfer-Encoding: 7Bit
X-Provags-ID: V03:K1:Dha7VVKaCw61kt718kL2Qi0szNfawpNo9/b1BGfPqOoWSLGmmX6
 sWBNpYUuCdivC4xEyWMizFD/nVwnxM2KY3qPpgRSh9jzORMrVFEIcE8YAsilCkEse1xifPU
 TGsiPq1IRCCmMbcgR7U4qMtOnhXzKH3yQtlTi0X4B5QemYUtwA/ORPNK++BJ0OkZwBnHCqm
 H8pTol2lM4dEG7P9cS2+w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:cF856D/4y+M=;hP0SC7l8xQTD3ZITdE7/vVtSgQL
 Bxiwal6iMQIa39JkdIWXQ+73HE2tYZH1LBp82OQ3//a5abdRdWm94TF/Rix/Bn++GIMZAg4dI
 eQ9Z+/KkivUqV5qNJ0gLbjAtrYmNUrWaZkLgRzKDYotzekKRL9g/3l59nFQpfgS3Df8l6ybC0
 QBJ8zRuTmuZ8ZgeX6m1LvtQ6ZQB3cQmcnOa0Om7//mU0EW8PYBNJ+VOPSu2pzc65XonN2XTYy
 gcJpw8qIjUHMy9WNzdEr2Yu26+a5VyWUJQ6pW0RcoBTU/4XBKnCowfnc3Al9Jf4Jdk+PQY9V+
 6vqiKr2rfw9MCHljUTDRahrdOCelIh5XWCcNLDpeMB5U6uvPYai9l03MJlvFfjnOBAIf/C/TW
 nlBoMWDfPJQryfB5MtPfTd/AOZ216THuDmsL/PudVf0DCbbc3tbhh7K6TGafRFaFb7lImx/pU
 i/DLx6kw7nIJnREcG/kgCXCB6kQkIkDh3mgGhoukXADCQi/T92gsupmmMUF9NvDwfNG4h7+u9
 ENmTfaijNvt4BglOyFQcN+Kmb7gDkurrtAR763LDWYUYBpuE/3/zT3HQ/1UX4/CRvAm1lci8E
 9y9CrN7yj8DzU5Yfe7KUrD4d1WdNMXmp12k9OlYfrK75juRWGYh0NBk0Q+ghsX1wSLfRfv1Db
 df3ryZ47a5OlTee2YdLcVyMIvOae6LE4GT9ZDZXORQSbl3L9l3Q1HfBmJB2ha+QZ8aLCWkVVP
 4c49yVmh9a4e0Is2LrDrh9YRABT2eKJ/djIy9z5srlCfo6XAmq3xOHZXJV2Gnvjhj3LRc6RAh
 0vhEq2SOL/1PiiR5sQUvnnq71L5UJ/vUr3Vs+KX3/viEgnrBjqcPI+R8H+iHoCuQkiLzyDsHq
 ruLyjAbC4OTb54WAehGPyKzqKEifaqAWlbroYfJNkQusGrHz3Xa9eGMK2OP5HJbHM4DEz5uis
 txmjdKfp6mEXDkLyYlSkqJGqbosWtxTTROuwRc/dBpC9tSluGVwJSpa+TJEP1KdXtnQE0fKFF
 hU4Lo/hfdpjYx1lD8GSAyxsYfmrLeob83R0Vpf97BfdSCjZ0DB8wV4unNK4M6C6/cNUH1HbyE
 F1OOOmUC+gpOVD2PJrccRneT4nCfXqkGnVcdVXiRknUi/ke7AedgEjNnALKFpTTtNKKlVBEpX
 3LqWKKLcgt2Ut4fZt18DajuI8WuZBHcf/t/nYRYKYiOZCHu8JaZrZ+VvPu1YwhsTKhRF9TMnp
 6wonvXbbsWsQ+ZD4ewSrJMYhTyGXi9iTtEQZ2Q//x3hk3CffeCCHTLz7uDUG3Uw0U8xq4PvCN
 gY/W1VuF39/IjT495A/oc8N4Iu8oNZzzIHaJt41jg5ZfhLwzcv4QB0j0KV2HktMift9F2pMVF
 QDRMMK8C/YEaB2omQu8wro8R5MMz1+22lysXRw6uzVz4RF0EVLhRtCMlMdlBX4KL9vzpsDBYp
 vkI2otByfIexeZ5/mSQFRomaP7Ffq0aCJXG1HpUmx1kSyKdBxUSCKhsFVTvW1c5z0ssZz17pb
 OpMWvfoy30HSxTDjLEbHrt43j1wsrcE7q1T/y7yh3sRTCukWT0rhs/n2tn6KlRWMmpF2lIogE
 b/jwDs3Cmudc11JQHAPzBkS2dNubdmi9gdOWnXs8GtGC42eSLHRQkJ3PqkXKabZevIzFOzsLd
 zRAccWg1h9ULzJDXmSvmKjU4p/KHGlnTzUWpsNqzo/tjKsHdh9fnYBCh74IhAJo+IWTJOra3W
 WMGJsLLPspg2BgA5kZy81+bSFCHTOypRsgS2vmgOuBvfKwfFHkWt+2KFba8H1VrFbPmq9B6r7
 YVh1QqLQAXUp+uhsk6pykDjwsboAiYCITqd9DBXQWfWrCzvQ85iN+lIbAn86brqkNVfgZFRbp
 23Yldt+5+hrD0bLXJkhE3XcZe3e40VUim1OZr/qzlUFy5ZwYfuVthb8luYg6Lkq5LdLjly5Rq
 vYUdAeIbUAr1wBdl28mW/g7eAJBmaSLxDzQrlud1W9+hNJJ+I27BoJCMY1Eag5IuYSuOvmWeg
 aY7PuFwnwT508kkMOLrIcCrr15ONGUa00o7PvjJP06cI4B1+zsJz/wJfvEqvz1dtWXnqisuuo
 9u/xCxhnvdLgisZLop8ag+M7noXQOsRO6K8Toja9670/YrNzTfilBMsYcMGnR95GzfCYsu7GO
 RAtPtnd9Jqi831lB3ug/2EKp1zFs7ran5xjy6VskCiz6rOzffFTt2wXyTXxP44XDjeGhjpL1t
 Ogi1NRY7JBbBw9rO4veoqLIq7pGMAqXRqzPjW7gIm4UcDvGEnseny4v6W7OZqIK8sq5xNvRf5
 DgDbn8ytMOwGXtihbL2J0Tu0jnDoGdvMh3jRgLZGMh/f8e8Nldj3GbFWvI1HBEMrxuowZmaWo
 po5karRdhX+PxK3NTXssYxGvnddEjdbZ69CD7HualkES/IN3DDN8ijYnHaV+nuWuR2fDEkRUl
 Wc4lAP54QfpaN2ccs1YBoZwFDPUGKi+jVlzYHq+FhgP8T00Ec3uhyksDgcPLQqsYu5Nq4g6cI
 5c/a7Hv7WMJTD0qP0aukcO6UDn7lvYssQd5ACABoyBdaXzTLgcfymi7KP3Tz55OlqwMxmNiUW
 6ig44hJUg3mHc/38fCMBoxIvpH+07EML3m9xHV64TRR6yg38QVfAcEFSg5aeZ20TuVZdS+WBj
 f8kLgttg8YX2AVDiKnWqEbQ9moVlMJQGTc9HtSGaTBakq4AtuT2mDTalqt/BgmxZS6NpLePgm
 Td05mYwSAlVOsM9Z+V6KGfQM0AV2UWx/0eykHiCLqmLkopdAkpYSWWBF6fwD93g+vtpxkWKyh
 3rDQz330GZkfLP91hK92cy3OQ0FIvdwEm7zanoA/VNzGt0StAN5wX5XN6zZaWJ0a+IwoFKbnD
 +GNpOfwDKFj8kUeUS3gkrt1qE0uNhoc3dP36tf7J2m/4friGLgJjvDDWmj8hoKKx1sRUhNWgd
 zBb5wgrc03Jp97BQ2cPpkMUEb92c7gfzUgr261Lqkq7wU4zbRUPSsn0kWCTCJ6c64bwcwILrE
 sAWf6yw9ecTl+pMx+obvh29xQ69V9QLUIxQ9icftbXmjhGfsLgP0Un5tEBZU+LnwdKgyAIUoB
 7Hex1w+T/yILvJzbnm574K3XeoY3/2UQaxqGL0s0V6MeTOcgDQ4ORTlGg23Ibz1/ouCSMb5gf
 jyhv/V6Gq7mh+J3DI59W9KpIWOsMl/pRZZSUOKnN3Q5fztp35uc0BbhdeO5RYinrb1z52skJn
 sT23SfuueYV7QNJxNvEeprG9d2r/DmdX+F7FsMusYZ4gfWkk5eg0X/yU/faS5FRqsCDGKR8Gq
 1ScC758k9cbACA4TJ8YcolZj1CRJqP8ODc1wBHPp787FliWdL58vLwveEYXmojbMlz2oQNuSl
 aVyiUGnAOWHCaPXvqDHQ1VJPpI2zOJkjfx4wzriaXZB9gJRPVrUqfsM6rhwpDZlk4w3wvBU20
 5mDel3dWh5z3UjcKmBiSkmcv8w8Ey01kTQhM3QpqMkbX17sSynHeQXaG8mhGaN0RS9wr9uTM0
 2Y95tQOA94cXyyLi9U3E3BoKWlgWNUJ6YLDUUptSZKPBFPLeISBJVtqU7O4Csatq7yJnNa32l
 3ndSJbxXYu8KxL9JqCAda7lsHKh31lKXN/JcsYSIhkFaSWT9cy8f3yIIxS4w67aO8ZocKdFLs
 UYoMhY1edOWTpJU/A+tFb6upucIFwR+nXSzTVQ3EPtSFs2lo6S4m/IRXNWaVqQgh70cZr44p2
 U8a+HrLZmJ57XjoD+Pr96nACI6D3Mq5BipV5RX7UiEzOLrnm73T0WSgLBnccSY2ZQ0Mpqqnx2
 tTg/D3oXFUlO6ieRwy81H+KhYiFX8cWWxhZtOLyu1WpqKaSb7DQNkyk1GkqRM0zCMnrJFRlHb
 FxiA8eSBlgZKBoS36hD2bYdigCJuxWqdItJj5yso81Cdm1sPzrz6ZKXXBcbIpb57zz9DB21fo
 6/dR5cb2VN53SHyS2vOIW27n45Cg3avHM+seScoH7Ae8fFDzfqJyrlxhIBUu/BX7Lc8FfOi5s
 yHtoYOVdUVZ+NLBkvC2QgeFFQyG1YiqhFgm/3mSjv6HD8xNOxrgSayRcHPMJCpLEznq+LUbY2
 NRwNuoUxHL6/ngEA7IJSVn3STR1jxj/TuJQYes361ssC86iCRZunWzXHpUXMd8tUJWxdfOUpP
 swh1iiNwBQ+MEyacb7z1ZWSPxutoDu9/wP7pCAvXRZFABDZjDrYeTkUgX9/E1o2i8O8TY68KK
 +VCJSwfDe+s5oJqZQmL9Vmsy5NldcxSdXSlFLlzJeZowbD2zBFHkD3OEIbDxbzRoF+hsSl0LT
 nxvD4D6Hmh+LUjIAKgDpuPDbuLad/l0YO8FrTtg2oCkB61I7kTwu7jgEtl6W5egJ4FhODgxcf
 aJnDjCnecHrrL0b012J4AZAlS5HTNvXxZ+OJFr/TJusb9y/jQ8E4yQEMHC7uqrQSB6wZOn3Ia
 KC4YOMtmrFDgYq35TtqQyh/KTrJVnOVlE84gVGYNKZ7gv/XUcPNi5hHGRdlCcyUiokRic8KvB
 +oFc076IAq84sJqHURodXuxFnlCjYLrRlJOuXN3Z0+sHhHY9F87gDHiHcttEjWxqqKnfm2Vbg
 0qthpfM5JH5XLFgxvHkiMJTA8X1I4u3znFlb0ywy68yt74FiU/SufKbFOprT1V3P47VJ1jxUf
 9+625ZG3yvzNti4LNQUgiYLbKsSs+JuZavnIDMf79tpNHQYB9AXCW9iu48JIQukEIHcLaI55X
 ZQULaSArNVijKc0x8NT4BkTDPDTuGftItJB43cCtt28yml8ATRu6sFKJ1oBq26uv2XKs5lvfq
 3y3JWqU7N1GXolYYS2fZuuIVco4LL4GMUukYMZTmiI5IkXHc2T1jNQYfFtzig38BO4f0ToeQa
 3ObCijnsSlBYbwsKqXkoscXABQzRwHWI7j/KsSIyVfdtuTwpBe0FNhz6ZS/EvPjgzJUrPHUaq
 mZvnXX8nNwF6fPd9F0DOHR2JOXoq7jr6mLate5VC/wi3pDUftUQA2Q3lrLOWvgUtoD9POqD87
 Q+f1JyYvtpSAEYgtzbm3ZntPahXyuTJmU9/UC53TQ7OBqaYNHajk/8lUAUD5eLCCjEGfTEzO8
 xBgjS74Fy5wIXUzeVdHreBOuDBJflEC9yhubP4XcV7Yz9QQIFNhtkXI2gFaEohMldm2k8wVLh
 4KdPSqQhFILhAzAcx3BbCn2bcIlqHEporqI1jR6F9pSdaTy63c8OF29ONZ+gADwEX9dOeG2oy
 gwd25tNdjQsKN/bUKQSJpcckOeZ6py/m8FpfL1Hq6je7CpYjd0f3vGr09N1wdK0P0/OXiHvTg
 N5TQIKGPmQ55lxPp8F7X1ctUjVqs92PoxiTMsIOYWv9Q9khcVuAY4Y3q8TexAZ4pnU7wUic9s
 46tthJqTjageBybLa2SFxUGGWJm7wEpBmYCcPHAGHxzQCT1LPUlbW9wCQAWKmQk3zXo6JhHOa
 4bYFeqSMQk07wnVA3PTtcu5XjNvEgtzSpdst4G9L8sf23V/6bHngoNp+adRO3W6j9CfCpbLFY
 jr5DA2QYUsXri2NK8I3hmnitKHT7PC3DloBTxqKAPWwYI0f83S4j/tulhulPBFbX5TAEpyxYb
 qWbkJc3SCCBr++b+yNS/ch8zy7gbU7JmibZYxMuiXs0M5ntf8JQKMsiFzMF4rahWofUyfHdNm
 DbCURjM6c9QAGfOkRtseWNjwX02Ztavo8ch5bLva2IDL7RNyOneFtUTz+cWa6yrsAwQfKjrhI
 rgFlF7V72aiQSwdB5IxtZ7LLZ6rO6kBNPxXaWi3ORL99FjO7oTiIm/9vbzfAFF4lEGNyqjqbz
 glR0i+Yaop3ZnW6FbzWDPoEnPrLEr8XS2JA5jZ7uXqhKdC2hBD1g+KYm2Ib59EsllOPh230Qw
 s0liqRjN08f+2w30nUBCTiCAm1VdSqvdP6kh27tw2/Mftl+ljeFXZ3UU5+nNg3TEA7iMv/oHU
 hZ6K4eaR2qZU2iXWWk4XQdqrF/POGfqchHpylxSLTT6514thuBeHCiMgaust7DO/UlyNtk57K
 vds8Y0pWHAO4flPLA1Fjy40b3hBU9kbjSCy2iVp7VMezAXlk8hLRRlf2cQHVvDXZ0Z0e6NhSd
 DW7qwlg+8dURZBhlVIVjddfijIWDHMSByUZJl68TjrBDgpfx6Svyijl6IeRgN8LsQyGzB1GXA
 kIF3BlFUB2Z085AiRQo2su9+l1pH44+Tgh1tEnc9aR54xK18qGjE/u+8yunk9zkzvG42TPrE0
 7/A8HEvrcrY/HlIJ8k1oNuKmC8YFoT/rWDMpaRrydiBv1JDxG/CGP575mKO4JX3r8bN6EJx+T
 GSwLH8HhuCfnu4K+8Qnzphqpja7xHVaRNmQQPGP+pibcthXbGWu1zXPTsTfe4qvtYhglONR4v
 edCbJDUZIzzdbALSYltr51S0WK6FNZwc8FZkDxnluWDfIy0YIDgyWi3swnW17lejbzhU4Tg1j
 oG295yCKBSr9gkJFlkPli/8Z/ZxtW7KLl84kn2tqhBnDPw/ykm/tpQ7IRBBYHatEunr/F7kgC
 tYhAeQ5ZJFUy+jX+jUdhkKs706xnbCCLkn0HYw85A6a8xlBgtrpWYuEPtxXXJFgN8IFAWTjZy
 zwi4LBhks7gSZXqzLk02j62/laGmvNi1gc/XtHf3wjfAB1iidb6g3bqC45SJJFiKiwIp09UYd
 gxkdUJC/SffKjlMiGH5f7K2wgfeWSHJweBo77A3Vs3PZkWHPrbSR4yzBn6Y5ezloHlpW8StV6
 R2+QF+gUmX+uGMvSW36B5KLWZIY2tUt3pOtsgGqr3XhnRAkwYCnhcH9SvJR7fFcIfZFArMe3V
 pFrryi+TBssSrP/BhuhYvfBZnxeTiLQV1PRbLU0FCai9zgxrZdd3PuQRVmH3tTVw1Xd44OvQr
 oU3rtrP4WpYLtvVoz1aGJEj3zCaMEmT2SKZlaVDSTTyno8rnmxQXLPApTbjwygJgJaR7EIZ6P
 QmWl4zSMPRBFgA/j4HeynlxtiffDWN1vooLicpMsaJX6EPpP5SWuUgP+vvhaY9sm46Iwm03h+
 X5PSqX0y/ScAuU6tRcZT5Rd5eCucGDkdq7CQgyssruwgPzLcNcvpmihgapiq16PrA3fXbYS8t
 W9WZ/Q2eTHdYOYPzU59L7UnLQxnnJ+p8vt4PxUGEJCdB6P22e1mpynOJ21RWzeLWBYf5UHpWt
 /5LGQvAPJyyUXB6OOqWLn4DEnV2QIkQ22ALOzbJT9jnipDSPXVb5oTTbLp+2DvDfK4ujOtP0m
 7VKrcDGlA0rL6ZHfXhu0AByCHthgxjIzjipcpm1XfKCPIpJXeCPSNT8E+YyhvwzP2oXTIufMi
 9lMLMTs2QEki6G4

This is a multi-part message in MIME format.

--nextPartbO8u4rJJRHiGxwpdarZOMw
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

On Tuesday, 1. Dezember 2026 18:36:24 CET Mario Limonciello wrote:
> On 12/1/26 11:24, Achim L=C3=B6bbert wrote:
> > On Tuesday, 1. December 2026 15:53:25 CET Mario Limonciello wrote:
> >> On 12/1/26 08:45, Achim L=C3=B6bbert wrote:
> >>> Hi Mario,
> >>>=20
> >>> On Tuesday, 1. December 2026 05:29:52 CET Mario Limonciello wrote:
> >>> [...]
> >>>=20
> >>>> Can you have a try with this patch to force replug events?  I think =
it
> >>>> should help on top of Mika's other inline patch.  Whether it should =
be
> >>>> a
> >>>> quirk or some other form can be up for discussion.  Let's see if the
> >>>> concept works.
> >>>=20
> >>> Thanks for the patch and the bug description, which summarizes it very
> >>> well. I applied the patch together with Mika's patch against 7.4-rc5 =
and
> >>> rebuilt. I also deactivated my hook script using
> >>>=20
> >>> sudo chmod -x /etc/elogind/system-sleep/99-bolt-wake.sh
> >>>=20
> >>> and added 'log_buf_len=3D1M' on kernel command line to log more sleep
> >>> cycles.
> >>>=20
> >>> Attached dmesg log now shows two suspend/resume cycles with following
> >>> results:
> >>>=20
> >>> #1: PC resumes after 1st keypress and remote ssh to it works. U3225QE
> >>> wakes up from powersaving, but a screen image is shown only after
> >>> another
> >>> 2nd keypress. Seen this before with my hook script, and that's what t=
he
> >>> for loop is for: to prevent to return to elogind too early before DP-2
> >>> is
> >>> actually connected.
> >>>=20
> >>> #2: PC resumes, ssh works again, screen comes up from power saving, b=
ut
> >>> stays black again, unfortunately. But after waiting several (>10)
> >>> minutes, another keypress might still turn it on and unlock screen is
> >>> displayed.
> >>>=20
> >>> Another observation: with the latest patches, DP-2 status now always
> >>> shows
> >>> connected, even in case of black screen, for which it  showed
> >>> disconnected
> >>> before the patch.
> >>> $ for i in /sys/class/drm/card0-DP-*/status; do echo "$i: $(cat $i)";
> >>> done
> >>> /sys/class/drm/card0-DP-1/status: disconnected
> >>> /sys/class/drm/card0-DP-2/status: connected
> >>> /sys/class/drm/card0-DP-3/status: disconnected
> >>> /sys/class/drm/card0-DP-4/status: disconnected
> >>> /sys/class/drm/card0-DP-5/status: disconnected
> >>> /sys/class/drm/card0-DP-6/status: disconnected
> >>>=20
> >>> Confusing results. Certainly some race condition is involved.
> >>> Would be happy to assist with further testing.
> >>>=20
> >>> BR, Achim
> >>=20
> >> Confusing results indeed.  But I think this is at least the right
> >> direction.
> >>=20
> >> To rule out a race with a compositor; can you stop all userspace that
> >> holds DRM master and work from a VT while testing?
> >>=20
> >> Then the kernel should be lighting up all the displays and we shouldn't
> >> have to worry about anything induced by races.
> >=20
> > Good idea: service display-manager (sddm/wayland) deleted from run-level
> > default, reboot, with everything else unchanged. Text mode VTs only, no
> > GUI.
> >=20
> > To enter sleep, on the console this was executed 5 times:
> > $ echo mem | sudo tee /sys/power/state
> > wait until U3225QE enters power saving state, then press a key to wake =
up:
> >=20
> > Text mode console screen comes up immediately, turns black exactly once
> > for 2 seconds each time, then comes up solid without any further issues.
> >=20
> > 2 more times 'sudo tee /sys/power/state' printed "device or resource bu=
sy"
> > and sleep mode S3 was not entered, no clue why. But wanted to mention in
> > case there is something peculiar in the log.
> >=20
> > Log attached with 5 suspend/resume cycles
>=20
> OK so now with compositor out of the picture it sounds like what I would
> expect happens.  Basically it forces the plug event after resume and
> everything works fine.  I don't think the patch as I shared it is what
> we should be putting in.

Agreed, because of see below.

> The surprising part to me is that it was visible before the the black
> screen.  Is this consistent every single time?  Or just some cycles it
> happens?

In case you referred to this (just to avoid misunderstandings):
> > Text mode console screen comes up immediately, turns black exactly once
> > for 2 seconds each time, then comes up solid without any further issues.
Consistent: 2 second black console screen happened every of the 5 times wit=
h=20
Mika's and your patch applied (Log tb-resume-bug-dmesg.8.txt sent earlier).

> With just Mika's inline patch and no compositor/userspace running is it
> a failure rate when there is a black screen vs not?
The 2 second black console screen did not occur at all while trying 10 time=
s=20
with Mika's patch only. Log tb-resume-bug-dmesg.9.txt attached, with ~3=20
cycles, but I tested more than 10 cycles without 2s black screen showing up.

--nextPartbO8u4rJJRHiGxwpdarZOMw
Content-Disposition: attachment; filename="tb-resume-bug-dmesg.9.txt"
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"; name="tb-resume-bug-dmesg.9.txt"

[    0.000000] Linux version 7.4.0-rc5-x86_64 (root@dt8) (x86_64-pc-linux-=
gnu-gcc (Gentoo 16.2.1_p20260926 p1) 16.2.1 20260926, GNU ld (Gentoo 2.47 =
p1) 2.47.0) #2 SMP PREEMPT_DYNAMIC Tue Dec  1 19:36:05 CET 2026
[    0.000000] Command line:  dolvm crypt_root=3DLABEL=3Ddt8-luks root=3DL=
ABEL=3Ddt8-root resume=3DLABEL=3Ddt8-swap log_buf_len=3D1M drm.debug=3D0x1=
06 thunderbolt.dyndbg=3D+p
[    0.000000] BIOS-provided physical RAM map:
[    0.000000] BIOS-e820: [mem 0x0000000000000000-0x000000000009ffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x00000000000a0000-0x00000000000fffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x0000000000100000-0x00000000099fefff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x00000000099ff000-0x0000000009ffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x000000000a000000-0x000000000a1fffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x000000000a200000-0x000000000a23bfff]  ACP=
I NVS
[    0.000000] BIOS-e820: [mem 0x000000000a23c000-0x000000000affffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x000000000b000000-0x000000000b020fff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x000000000b021000-0x0000000087c2bfff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x0000000087c2c000-0x0000000095dabfff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x0000000095dac000-0x0000000097dabfff]  ACP=
I NVS
[    0.000000] BIOS-e820: [mem 0x0000000097dac000-0x0000000097ffefff]  ACP=
I data
[    0.000000] BIOS-e820: [mem 0x0000000097fff000-0x00000000988b9fff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x00000000988ba000-0x00000000988bafff]  ACP=
I NVS
[    0.000000] BIOS-e820: [mem 0x00000000988bb000-0x0000000099e83fff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x0000000099e84000-0x0000000099e85fff]  ACP=
I NVS
[    0.000000] BIOS-e820: [mem 0x0000000099e86000-0x0000000099ff9fff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x0000000099ffa000-0x0000000099ffcfff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x0000000099ffd000-0x0000000099ffffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [mem 0x000000009a000000-0x000000009bffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x000000009c000000-0x000000009d78ffff]
[    0.000000] BIOS-e820: [mem 0x000000009d790000-0x000000009d7effff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x000000009d7f0000-0x000000009d7f4fff]
[    0.000000] BIOS-e820: [mem 0x000000009d7f5000-0x000000009fffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x00000000a0000000-0x00000000dfffffff]
[    0.000000] BIOS-e820: [mem 0x00000000e0000000-0x00000000efffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x00000000f0000000-0x00000000f6ffffff]
[    0.000000] BIOS-e820: [mem 0x00000000f7000000-0x00000000ffffffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [mem 0x0000000100000000-0x0000000fde2fffff]  Sys=
tem RAM
[    0.000000] BIOS-e820: [gap 0x0000000fde300000-0x0000000fdf33ffff]
[    0.000000] BIOS-e820: [mem 0x0000000fdf340000-0x00000010801fffff]  dev=
ice reserved
[    0.000000] BIOS-e820: [gap 0x0000001080200000-0x000000fcffffffff]
[    0.000000] BIOS-e820: [mem 0x000000fd00000000-0x000000ffffffffff]  dev=
ice reserved
[    0.000000] NX (Execute Disable) protection: active
[    0.000000] APIC: Static calls initialized
[    0.000000] efi: EFI v2.11 by American Megatrends
[    0.000000] efi: ACPI=3D0x97d92000 ACPI 2.0=3D0x97d92014 TPMFinalLog=3D=
0x97d5e000 SMBIOS=3D0x8da1f000 SMBIOS 3.0=3D0x8da1e000 MEMATTR=3D0x833de01=
8 ESRT=3D0x8156bc18 RNG=3D0x97e22018 TPMEventLog=3D0x81c35018=20
[    0.000000] random: crng init done
[    0.000000] efi: Remove mem288: MMIO range=3D[0xe0000000-0xefffffff] (2=
56MB) from e820 map
[    0.000000] e820: remove [mem 0xe0000000-0xefffffff] device reserved
[    0.000000] efi: Remove mem289: MMIO range=3D[0xf7000000-0xfedfffff] (1=
26MB) from e820 map
[    0.000000] e820: remove [mem 0xf7000000-0xfedfffff] device reserved
[    0.000000] efi: Not removing mem290: MMIO range=3D[0xfee00000-0xfee00f=
ff] (4KB) from e820 map
[    0.000000] efi: Remove mem291: MMIO range=3D[0xfee01000-0xffffffff] (1=
7MB) from e820 map
[    0.000000] e820: remove [mem 0xfee01000-0xffffffff] device reserved
[    0.000000] efi: Remove mem293: MMIO range=3D[0x1060000000-0x10801fffff=
] (514MB) from e820 map
[    0.000000] e820: remove [mem 0x1060000000-0x10801fffff] device reserve=
d
[    0.000000] DMI: SMBIOS 3.8.0 present.
[    0.000000] DMI: Gigabyte Technology Co., Ltd. X870 AORUS ELITE WIFI7 I=
CE/X870 AORUS ELITE WIFI7 ICE, BIOS F13e 10/19/2026
[    0.000000] DMI: Memory slots populated: 2/4
[    0.000000] tsc: Fast TSC calibration using PIT
[    0.000000] tsc: Detected 4200.125 MHz processor
[    0.000068] e820: update [mem 0x00000000-0x00000fff] System RAM =3D=3D>=
 device reserved
[    0.000069] e820: remove [mem 0x000a0000-0x000fffff] System RAM
[    0.000074] last_pfn =3D 0xfde300 max_arch_pfn =3D 0x400000000
[    0.000078] MTRR map: 7 entries (3 fixed + 4 variable; max 20), built f=
rom 9 variable MTRRs
[    0.000079] x86/PAT: Configuration [0-7]: WB  WC  UC- UC  WB  WP  UC- W=
T =20
[    0.000229] last_pfn =3D 0x9a000 max_arch_pfn =3D 0x400000000
[    0.002514] esrt: Reserving ESRT space from 0x000000008156bc18 to 0x000=
000008156bc50.
[    0.002520] e820: update [mem 0x8156b000-0x8156bfff] System RAM =3D=3D>=
 device reserved
[    0.002544] Using GB pages for direct mapping
[    0.003549] printk: log buffer data + meta data: 1048576 + 3670016 =3D =
4718592 bytes
[    0.003550] printk: early log buf free: 257240(98%)
[    0.003550] Secure boot enabled
[    0.003552] ACPI: Early table checksum verification disabled
[    0.003554] ACPI: RSDP 0x0000000097D92014 000024 (v02 ALASKA)
[    0.003556] ACPI: XSDT 0x0000000097D91728 00012C (v01 ALASKA A M I    0=
1072009 AMI  01000013)
[    0.003559] ACPI: FACP 0x0000000097FE7000 000114 (v06 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003562] ACPI: DSDT 0x0000000097F63000 079C80 (v02 ALASKA A M I    0=
1072009 INTL 20230628)
[    0.003563] ACPI: FACS 0x0000000097D8E000 000040
[    0.003564] ACPI: _SDM 0x00000000988BA000 000055 (v03 ALASKA A M I    0=
1072009 AMI  01000013)
[    0.003565] ACPI: HWIN 0x0000000097FFE000 00006C (v00 GBT    AMD      0=
0050000 AMI  01000013)
[    0.003567] ACPI: SSDT 0x0000000097FF2000 00B10F (v02 GBT    GSWApp   0=
0000001 INTL 20230628)
[    0.003568] ACPI: SSDT 0x0000000097FE9000 00837C (v02 AMD    Splinter 0=
0000002 MSFT 04000000)
[    0.003569] ACPI: SSDT 0x0000000097FE8000 000221 (v02 ALASKA CPUSSDT  0=
1072009 AMI  01072009)
[    0.003570] ACPI: FIDT 0x0000000097FE1000 00009D (v01 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003572] ACPI: MCFG 0x0000000097FE0000 00003C (v01 ALASKA A M I    0=
1072009 MSFT 00010013)
[    0.003573] ACPI: HPET 0x0000000097FDF000 000038 (v01 ALASKA A M I    0=
1072009 AMI  00000005)
[    0.003574] ACPI: WDRT 0x0000000097FDE000 000047 (v01 ALASKA A M I    0=
1072009 AMI  00000005)
[    0.003575] ACPI: FPDT 0x0000000097FDD000 000044 (v01 ALASKA A M I    0=
1072009 AMI  01000013)
[    0.003576] ACPI: VFCT 0x0000000097FE2000 004284 (v01 ALASKA A M I    0=
0000001 AMD  33504F47)
[    0.003577] ACPI: SSDT 0x0000000097F5C000 00547E (v02 AMD    AMD CPU  0=
0000001 AMD  00000001)
[    0.003578] ACPI: BGRT 0x0000000097F62000 000038 (v01 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003580] ACPI: TPM2 0x0000000097F5B000 00004C (v04 ALASKA A M I    0=
0000001 AMI  00000000)
[    0.003581] ACPI: SSDT 0x0000000097F5A000 000CDE (v02 AMD    OEMACP   0=
0000001 INTL 20230628)
[    0.003582] ACPI: WPBT 0x0000000097E4E000 000034 (v01 ALASKA A M I    0=
0000001 GBT  25021100)
[    0.003583] ACPI: SSDT 0x0000000097E40000 00D2AE (v02 AMD    DISCUSB4 0=
0000002 INTL 20230628)
[    0.003584] ACPI: SSDT 0x0000000097E3F000 0006D4 (v02 AMD    CPMWLRC  0=
0000001 INTL 20230628)
[    0.003585] ACPI: SSDT 0x0000000097E3D000 00169E (v02 AMD    CPMDFIG2 0=
0000001 INTL 20230628)
[    0.003586] ACPI: SSDT 0x0000000097E3A000 002AA6 (v02 AMD    CDFAAIG2 0=
0000001 INTL 20230628)
[    0.003588] ACPI: SSDT 0x0000000097E30000 0098A6 (v02 AMD    CPMCMN   0=
0000001 INTL 20230628)
[    0.003589] ACPI: SSDT 0x0000000097E2D000 0026D3 (v02 AMD    AOD      0=
0000001 INTL 20230628)
[    0.003590] ACPI: MHSP 0x0000000097E2C000 0000C8 (v04 AMD    AGESA    2=
0505348 ?    00000001)
[    0.003591] ACPI: SSDT 0x0000000097E2B000 0000E5 (v02 MSFT   MHSP     0=
0000004 INTL 20230628)
[    0.003592] ACPI: WSMT 0x0000000097E2A000 000028 (v01 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003593] ACPI: APIC 0x0000000097E29000 00015E (v06 ALASKA A M I    0=
1072009 AMI  00010013)
[    0.003595] ACPI: IVRS 0x0000000097E28000 0001FE (v02 AMD    AmdTable 0=
0000001 AMD  00000001)
[    0.003596] ACPI: SSDT 0x0000000097E27000 000500 (v02 AMD    MEMTOOL0 0=
0000002 INTL 20230628)
[    0.003597] ACPI: SSDT 0x0000000097E26000 0009D0 (v02 AMD    CPMMSOSC 0=
0000001 INTL 20230628)
[    0.003598] ACPI: SSDT 0x0000000097E25000 00047C (v02 AMD    AMDWOV   0=
0000001 INTL 20230628)
[    0.003599] ACPI: SSDT 0x0000000097E24000 000FFD (v02 AMD    CPMACPV5 0=
0000001 INTL 20230628)
[    0.003600] ACPI: SSDT 0x0000000097E23000 00044E (v02 AMD    AmdTable 0=
0000001 INTL 20230628)
[    0.003601] ACPI: Reserving FACP table memory at [mem 0x97fe7000-0x97fe=
7113]
[    0.003602] ACPI: Reserving DSDT table memory at [mem 0x97f63000-0x97fd=
cc7f]
[    0.003603] ACPI: Reserving FACS table memory at [mem 0x97d8e000-0x97d8=
e03f]
[    0.003603] ACPI: Reserving _SDM table memory at [mem 0x988ba000-0x988b=
a054]
[    0.003603] ACPI: Reserving HWIN table memory at [mem 0x97ffe000-0x97ff=
e06b]
[    0.003604] ACPI: Reserving SSDT table memory at [mem 0x97ff2000-0x97ff=
d10e]
[    0.003604] ACPI: Reserving SSDT table memory at [mem 0x97fe9000-0x97ff=
137b]
[    0.003605] ACPI: Reserving SSDT table memory at [mem 0x97fe8000-0x97fe=
8220]
[    0.003605] ACPI: Reserving FIDT table memory at [mem 0x97fe1000-0x97fe=
109c]
[    0.003606] ACPI: Reserving MCFG table memory at [mem 0x97fe0000-0x97fe=
003b]
[    0.003606] ACPI: Reserving HPET table memory at [mem 0x97fdf000-0x97fd=
f037]
[    0.003606] ACPI: Reserving WDRT table memory at [mem 0x97fde000-0x97fd=
e046]
[    0.003607] ACPI: Reserving FPDT table memory at [mem 0x97fdd000-0x97fd=
d043]
[    0.003607] ACPI: Reserving VFCT table memory at [mem 0x97fe2000-0x97fe=
6283]
[    0.003607] ACPI: Reserving SSDT table memory at [mem 0x97f5c000-0x97f6=
147d]
[    0.003608] ACPI: Reserving BGRT table memory at [mem 0x97f62000-0x97f6=
2037]
[    0.003608] ACPI: Reserving TPM2 table memory at [mem 0x97f5b000-0x97f5=
b04b]
[    0.003609] ACPI: Reserving SSDT table memory at [mem 0x97f5a000-0x97f5=
acdd]
[    0.003609] ACPI: Reserving WPBT table memory at [mem 0x97e4e000-0x97e4=
e033]
[    0.003609] ACPI: Reserving SSDT table memory at [mem 0x97e40000-0x97e4=
d2ad]
[    0.003610] ACPI: Reserving SSDT table memory at [mem 0x97e3f000-0x97e3=
f6d3]
[    0.003610] ACPI: Reserving SSDT table memory at [mem 0x97e3d000-0x97e3=
e69d]
[    0.003611] ACPI: Reserving SSDT table memory at [mem 0x97e3a000-0x97e3=
caa5]
[    0.003611] ACPI: Reserving SSDT table memory at [mem 0x97e30000-0x97e3=
98a5]
[    0.003611] ACPI: Reserving SSDT table memory at [mem 0x97e2d000-0x97e2=
f6d2]
[    0.003612] ACPI: Reserving MHSP table memory at [mem 0x97e2c000-0x97e2=
c0c7]
[    0.003612] ACPI: Reserving SSDT table memory at [mem 0x97e2b000-0x97e2=
b0e4]
[    0.003613] ACPI: Reserving WSMT table memory at [mem 0x97e2a000-0x97e2=
a027]
[    0.003613] ACPI: Reserving APIC table memory at [mem 0x97e29000-0x97e2=
915d]
[    0.003613] ACPI: Reserving IVRS table memory at [mem 0x97e28000-0x97e2=
81fd]
[    0.003614] ACPI: Reserving SSDT table memory at [mem 0x97e27000-0x97e2=
74ff]
[    0.003614] ACPI: Reserving SSDT table memory at [mem 0x97e26000-0x97e2=
69cf]
[    0.003615] ACPI: Reserving SSDT table memory at [mem 0x97e25000-0x97e2=
547b]
[    0.003615] ACPI: Reserving SSDT table memory at [mem 0x97e24000-0x97e2=
4ffc]
[    0.003615] ACPI: Reserving SSDT table memory at [mem 0x97e23000-0x97e2=
344d]
[    0.004818] ACPI: PM-Timer IO Port: 0x808
[    0.004822] ACPI: LAPIC_NMI (acpi_id[0xff] high edge lint[0x1])
[    0.004835] IOAPIC[0]: apic_id 32, version 33, address 0xfec00000, GSI =
0-23
[    0.004839] IOAPIC[1]: apic_id 33, version 33, address 0xfec01000, GSI =
24-55
[    0.004840] ACPI: INT_SRC_OVR (bus 0 bus_irq 0 global_irq 2 dfl dfl)
[    0.004841] ACPI: INT_SRC_OVR (bus 0 bus_irq 9 global_irq 9 low level)
[    0.004843] ACPI: Using ACPI (MADT) for SMP configuration information
[    0.004844] ACPI: HPET id: 0x10228201 base: 0xfed00000
[    0.004849] e820: update [mem 0x82861000-0x828b7fff] System RAM =3D=3D>=
 device reserved
[    0.004856] CPU topo: Max. logical packages:   1
[    0.004857] CPU topo: Max. logical nodes:      1
[    0.004857] CPU topo: Num. nodes per package:  1
[    0.004858] CPU topo: Max. logical dies:       1
[    0.004859] CPU topo: Max. dies per package:   1
[    0.004861] CPU topo: Max. threads per core:   2
[    0.004862] CPU topo: Num. cores per package:     8
[    0.004862] CPU topo: Num. threads per package:  16
[    0.004862] CPU topo: Allowing 16 present CPUs plus 0 hotplug CPUs
[    0.004874] PM: hibernation: Registered nosave memory: [mem 0x00000000-=
0x00000fff]
[    0.004875] PM: hibernation: Registered nosave memory: [mem 0x000a0000-=
0x000fffff]
[    0.004876] PM: hibernation: Registered nosave memory: [mem 0x099ff000-=
0x09ffffff]
[    0.004877] PM: hibernation: Registered nosave memory: [mem 0x0a200000-=
0x0a23bfff]
[    0.004877] PM: hibernation: Registered nosave memory: [mem 0x0b000000-=
0x0b020fff]
[    0.004878] PM: hibernation: Registered nosave memory: [mem 0x8156b000-=
0x8156bfff]
[    0.004879] PM: hibernation: Registered nosave memory: [mem 0x82861000-=
0x828b7fff]
[    0.004880] PM: hibernation: Registered nosave memory: [mem 0x87c2c000-=
0x97ffefff]
[    0.004881] PM: hibernation: Registered nosave memory: [mem 0x988ba000-=
0x988bafff]
[    0.004881] PM: hibernation: Registered nosave memory: [mem 0x99e84000-=
0x99e85fff]
[    0.004882] PM: hibernation: Registered nosave memory: [mem 0x99ffa000-=
0x99ffcfff]
[    0.004883] PM: hibernation: Registered nosave memory: [mem 0x9a000000-=
0xffffffff]
[    0.004884] [gap 0xa0000000-0xfedfffff] available for PCI devices
[    0.004885] Booting paravirtualized kernel on bare hardware
[    0.004887] clocksource: refined-jiffies: mask: 0xffffffff max_cycles: =
0xffffffff, max_idle_ns: 19112604462750000 ns
[    0.011814] Zone ranges:
[    0.011815]   DMA      [mem 0x0000000000001000-0x0000000000ffffff]
[    0.011816]   DMA32    [mem 0x0000000001000000-0x00000000ffffffff]
[    0.011817]   Normal   [mem 0x0000000100000000-0x0000000fde2fffff]
[    0.011817]   Device   empty
[    0.011818] Movable zone start for each node
[    0.011818] Early memory node ranges
[    0.011818]   node   0: [mem 0x0000000000001000-0x000000000009ffff]
[    0.011819]   node   0: [mem 0x0000000000100000-0x00000000099fefff]
[    0.011819]   node   0: [mem 0x000000000a000000-0x000000000a1fffff]
[    0.011819]   node   0: [mem 0x000000000a23c000-0x000000000affffff]
[    0.011820]   node   0: [mem 0x000000000b021000-0x0000000087c2bfff]
[    0.011820]   node   0: [mem 0x0000000097fff000-0x00000000988b9fff]
[    0.011821]   node   0: [mem 0x00000000988bb000-0x0000000099e83fff]
[    0.011821]   node   0: [mem 0x0000000099e86000-0x0000000099ff9fff]
[    0.011821]   node   0: [mem 0x0000000099ffd000-0x0000000099ffffff]
[    0.011822]   node   0: [mem 0x0000000100000000-0x0000000fde2fffff]
[    0.011822] Initmem setup node 0 [mem 0x0000000000001000-0x0000000fde2f=
ffff]
[    0.012112] On node 0, zone DMA: 1 pages in unavailable ranges
[    0.012134] On node 0, zone DMA: 96 pages in unavailable ranges
[    0.012333] On node 0, zone DMA32: 1537 pages in unavailable ranges
[    0.012352] On node 0, zone DMA32: 60 pages in unavailable ranges
[    0.015088] On node 0, zone DMA32: 33 pages in unavailable ranges
[    0.015232] On node 0, zone DMA32: 33747 pages in unavailable ranges
[    0.015262] On node 0, zone DMA32: 1 pages in unavailable ranges
[    0.015264] On node 0, zone DMA32: 2 pages in unavailable ranges
[    0.015265] On node 0, zone DMA32: 3 pages in unavailable ranges
[    0.099094] On node 0, zone Normal: 24576 pages in unavailable ranges
[    0.099126] On node 0, zone Normal: 7424 pages in unavailable ranges
[    0.099134] setup_percpu: NR_CPUS:64 nr_cpumask_bits:16 nr_cpu_ids:16 n=
r_node_ids:1
[    0.099323] percpu: Embedded 61 pages/cpu s212992 r8192 d28672 u262144
[    0.099326] pcpu-alloc: s212992 r8192 d28672 u262144 alloc=3D1*2097152
[    0.099328] pcpu-alloc: [0] 00 01 02 03 04 05 06 07 [0] 08 09 10 11 12 =
13 14 15=20
[    0.099340] Kernel command line:  dolvm crypt_root=3DLABEL=3Ddt8-luks r=
oot=3DLABEL=3Ddt8-root resume=3DLABEL=3Ddt8-swap log_buf_len=3D1M drm.debu=
g=3D0x106 thunderbolt.dyndbg=3D+p
[    0.099391] Unknown kernel command line parameters "dolvm crypt_root=3D=
LABEL=3Ddt8-luks", will be passed to user space.
[    0.100302] Dentry cache hash table entries: 8388608 (order: 14, 671088=
64 bytes, linear)
[    0.100660] Inode-cache hash table entries: 4194304 (order: 13, 3355443=
2 bytes, linear)
[    0.100728] software IO TLB: area num 16.
[    0.102219] Built 1 zonelists, mobility grouping on.  Total pages: 1615=
2680
[    0.102221] mem auto-init: stack:off, heap alloc:off, heap free:off
[    0.153990] SLUB: HWalign=3D64, Order=3D0-3, MinObjects=3D0, CPUs=3D16,=
 Nodes=3D1
[    0.154052] Dynamic Preempt: full
[    0.154104] rcu: Preemptible hierarchical RCU implementation.
[    0.154104] rcu: 	RCU restricting CPUs from NR_CPUS=3D64 to nr_cpu_ids=
=3D16.
[    0.154105] 	Trampoline variant of Tasks RCU enabled.
[    0.154105] 	Tracing variant of Tasks RCU enabled.
[    0.154106] rcu: RCU calculated value of scheduler-enlistment delay is =
10 jiffies.
[    0.154106] rcu: Adjusting geometry for rcu_fanout_leaf=3D16, nr_cpu_id=
s=3D16
[    0.154116] RCU Tasks: Setting shift to 4 and lim to 1 rcu_task_cb_adju=
st=3D1 rcu_task_cpu_ids=3D16.
[    0.162025] NR_IRQS: 4352, nr_irqs: 1096, preallocated irqs: 16
[    0.162224] rcu: srcu_init: Setting srcu_struct sizes based on contenti=
on.
[    0.162254] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffff=
ff, max_idle_ns: 19112604462750000 ns
[    0.162358] Console: colour dummy device 80x25
[    0.162360] printk: legacy console [tty0] enabled
[    0.162536] ACPI: Core revision 20260408
[    0.162942] clocksource: hpet: mask: 0xffffffff max_cycles: 0xffffffff,=
 max_idle_ns: 133484873504 ns
[    0.162963] APIC: Switch to symmetric I/O mode setup
[    0.162965] AMD-Vi: Force device table to maximum size
[    0.163182] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID00, rdevid:0xa0
[    0.163184] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID01, rdevid:0xa0
[    0.163185] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID02, rdevid:0xa0
[    0.163187] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID03, rdevid:0x98
[    0.163188] AMD-Vi: ivrs, add hid:AMDI0020, uid:ID04, rdevid:0x98
[    0.163189] AMD-Vi: Using global IVHD EFR:0x246577efa2254afa, EFR2:0x0
[    0.164568] ..TIMER: vector=3D0x30 apic1=3D0 pin1=3D2 apic2=3D-1 pin2=
=3D-1
[    0.212966] clocksource: tsc-early: mask: 0xffffffffffffffff max_cycles=
: 0x3c8ad771aab, max_idle_ns: 440795237871 ns
[    0.212972] Calibrating delay loop (skipped), value calculated using ti=
mer frequency.. 8400.25 BogoMIPS (lpj=3D42001250)
[    0.212994] x86/cpu: User Mode Instruction Prevention (UMIP) activated
[    0.213199] LVT offset 1 assigned for vector 0xf9
[    0.213201] LVT offset 2 assigned for vector 0xf4
[    0.213387] Last level iTLB entries: 4KB 512, 2MB 512, 4MB 256
[    0.213389] Last level dTLB entries: 4KB 3072, 2MB 3072, 4MB 1536, 1GB =
0
[    0.213393] process: using mwait in idle threads
[    0.213395] mitigations: Enabled attack vectors: user_kernel, user_user=
, guest_host, guest_guest, SMT mitigations: auto
[    0.213399] Speculative Store Bypass: Mitigation: Speculative Store Byp=
ass disabled via prctl
[    0.213401] Transient Scheduler Attacks: Mitigation: Clear CPU buffers
[    0.213403] Spectre V2 : Mitigation: Enhanced / Automatic IBRS
[    0.213404] Spectre V2 : User space: Mitigation: STIBP always-on protec=
tion
[    0.213405] Speculative Return Stack Overflow: Mitigation: Safe RET
[    0.213406] VMSCAPE: Mitigation: IBPB before exit to userspace
[    0.213408] Spectre V1 : Mitigation: usercopy/swapgs barriers and __use=
r pointer sanitization
[    0.213410] Spectre V2 : mitigation: Enabling conditional Indirect Bran=
ch Prediction Barrier
[    0.213413] active return thunk: srso_alias_return_thunk
[    0.213424] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating poin=
t registers'
[    0.213425] x86/fpu: Supporting XSAVE feature 0x002: 'SSE registers'
[    0.213426] x86/fpu: Supporting XSAVE feature 0x004: 'AVX registers'
[    0.213428] x86/fpu: Supporting XSAVE feature 0x020: 'AVX-512 opmask'
[    0.213429] x86/fpu: Supporting XSAVE feature 0x040: 'AVX-512 Hi256'
[    0.213430] x86/fpu: Supporting XSAVE feature 0x080: 'AVX-512 ZMM_Hi256=
'
[    0.213431] x86/fpu: Supporting XSAVE feature 0x200: 'Protection Keys U=
ser registers'
[    0.213432] x86/fpu: Supporting XSAVE feature 0x800: 'Control-flow User=
 registers'
[    0.213434] x86/fpu: Supporting XSAVE feature 0x1000: 'Control-flow Ker=
nel registers (KVM only)'
[    0.213435] x86/fpu: xstate_offset[2]:  576, xstate_sizes[2]:  256
[    0.213437] x86/fpu: xstate_offset[5]:  832, xstate_sizes[5]:   64
[    0.213438] x86/fpu: xstate_offset[6]:  896, xstate_sizes[6]:  512
[    0.213439] x86/fpu: xstate_offset[7]: 1408, xstate_sizes[7]: 1024
[    0.213440] x86/fpu: xstate_offset[9]: 2432, xstate_sizes[9]:    8
[    0.213442] x86/fpu: xstate_offset[11]: 2440, xstate_sizes[11]:   16
[    0.213443] x86/fpu: xstate_offset[12]: 2456, xstate_sizes[12]:   24
[    0.213444] x86/fpu: Enabled xstate features 0x1ae7, context size is 24=
80 bytes, using 'compacted' format.
[    0.242464] pid_max: default: 32768 minimum: 301
[    0.242559] VFS: Disk quotas dquot_6.6.0
[    0.242563] VFS: Dquot-cache hash table entries: 512 (4096 bytes)
[    0.242604] Mount-cache hash table entries: 131072 (order: 8, 1048576 b=
ytes, linear)
[    0.242636] Mountpoint-cache hash table entries: 131072 (order: 8, 1048=
576 bytes, linear)
[    0.242712] VFS: Finished mounting rootfs on nullfs
[    0.363103] smpboot: CPU0: AMD Ryzen 7 8700G w/ Radeon 780M Graphics (f=
amily: 0x19, model: 0x75, stepping: 0x2)
[    0.363349] Performance Events: Fam17h+ 16-deep LBR, core perfctr, AMD =
PMU driver.
[    0.363385] ... version:                   2
[    0.363387] ... bit width:                 48
[    0.363390] ... generic counters:          6
[    0.363392] ... generic bitmap:            000000000000003f
[    0.363394] ... fixed-purpose counters:    0
[    0.363397] ... fixed-purpose bitmap:      0000000000000000
[    0.363399] ... value mask:                0000ffffffffffff
[    0.363402] ... max period:                00007fffffffffff
[    0.363404] ... global_ctrl mask:          000000000000003f
[    0.363537] signal: max sigframe size: 3376
[    0.363567] rcu: Hierarchical SRCU implementation.
[    0.363570] rcu: 	Max phase no-delay instances is 1000.
[    0.363619] Timer migration: 2 hierarchy levels; 8 children per group; =
2 crossnode level
[    0.366670] smp: Bringing up secondary CPUs ...
[    0.366792] smpboot: x86: Booting SMP configuration:
[    0.366795] .... node  #0, CPUs:        #1  #2  #3  #4  #5  #6  #7  #8 =
 #9 #10 #11 #12 #13 #14 #15
[    0.384971] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[    0.394971] smp: Brought up 1 node, 16 CPUs
[    0.394971] smpboot: Total of 16 processors activated (134404.00 BogoMI=
PS)
[    0.394971] Memory: 63199128K/64610720K available (25386K kernel code, =
4191K rwdata, 16232K rodata, 20944K init, 3448K bss, 1398272K reserved, 0K=
 cma-reserved)
[    0.394971] devtmpfs: initialized
[    0.394971] x86/mm: Memory block size: 128MB
[    0.410612] ACPI: PM: Registering ACPI NVS region [mem 0x0a200000-0x0a2=
3bfff] (245760 bytes)
[    0.410612] ACPI: PM: Registering ACPI NVS region [mem 0x95dac000-0x97d=
abfff] (33554432 bytes)
[    0.410612] ACPI: PM: Registering ACPI NVS region [mem 0x988ba000-0x988=
bafff] (4096 bytes)
[    0.410612] ACPI: PM: Registering ACPI NVS region [mem 0x99e84000-0x99e=
85fff] (8192 bytes)
[    0.410612] posixtimers hash table entries: 8192 (order: 5, 131072 byte=
s, linear)
[    0.410612] futex hash table entries: 4096 (262144 bytes on 1 NUMA node=
s, total 256 KiB, linear).
[    0.410612] NET: Registered PF_NETLINK/PF_ROUTE protocol family
[    0.410612] DMA: preallocated 4096 KiB GFP_KERNEL pool for atomic alloc=
ations
[    0.410612] DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA pool for atom=
ic allocations
[    0.410612] DMA: preallocated 4096 KiB GFP_KERNEL|GFP_DMA32 pool for at=
omic allocations
[    0.410612] audit: initializing netlink subsys (disabled)
[    0.410612] audit: type=3D2000 audit(1796153893.240:1): state=3Dinitial=
ized audit_enabled=3D0 res=3D1
[    0.410612] thermal_sys: Registered thermal governor 'bang_bang'
[    0.410612] thermal_sys: Registered thermal governor 'step_wise'
[    0.410612] thermal_sys: Registered thermal governor 'user_space'
[    0.410612] thermal_sys: Registered thermal governor 'power_allocator'
[    0.410612] cpuidle: using governor ladder
[    0.410612] cpuidle: using governor menu
[    0.420303] efi: Freeing EFI boot services memory: 130240K
[    0.420308] acpiphp: ACPI Hot Plug PCI Controller Driver version: 0.5
[    0.420395] PCI: ECAM [mem 0xe0000000-0xefffffff] (base 0xe0000000) for=
 domain 0000 [bus 00-ff]
[    0.420413] PCI: Using configuration type 1 for base access
[    0.420509] ACPI: Added _OSI(Module Device)
[    0.420509] ACPI: Added _OSI(Processor Device)
[    0.420509] ACPI: Added _OSI(Processor Aggregator Device)
[    0.458927] ACPI: 18 ACPI AML tables successfully acquired and loaded
[    0.646964] ACPI: \_SB_: platform _OSC: OS support mask [006e7eff]
[    0.646964] ACPI: \_SB_: platform _OSC: OS control mask [006e7eff]
[    0.653325] ACPI: USB4 _OSC: OS supports USB3+ DisplayPort+ PCIe+ XDoma=
in+
[    0.653329] ACPI: USB4 _OSC: OS controls USB3+ DisplayPort+ PCIe+ XDoma=
in+
[    0.655402] ACPI: Interpreter enabled
[    0.655575] ACPI: PM: (supports S0 S3 S4 S5)
[    0.655578] ACPI: Using IOAPIC for interrupt routing
[    0.878439] PCI: Using host bridge windows from ACPI; if necessary, use=
 "pci=3Dnocrs" and report a bug
[    0.878445] PCI: Ignoring E820 reservations for host bridge windows
[    0.879244] ACPI: Enabled 10 GPEs in block 00 to 1F
[    0.882730] ACPI: \_SB_.PCI0.GP11.PWRS: New power resource
[    0.883989] ACPI: \_SB_.PCI0.GP11.SWUS.PWRS: New power resource
[    0.885071] ACPI: \_SB_.PCI0.GP12.PWRS: New power resource
[    0.886143] ACPI: \_SB_.PCI0.GP12.SWUS.PWRS: New power resource
[    0.887983] ACPI: \_SB_.PCI0.GP17.XHC0.P0U0: New power resource
[    0.890419] ACPI: \_SB_.PCI0.GP17.XHC1.P0U1: New power resource
[    0.893658] ACPI: \_SB_.PCI0.GP19.XHC3.PWRS: New power resource
[    0.895734] ACPI: \_SB_.PCI0.GP19.XHC4.PWRS: New power resource
[    0.897817] ACPI: \_SB_.PCI0.GP19.NHI0.PWRS: New power resource
[    0.898926] ACPI: \_SB_.PCI0.GP19.NHI1.PWRS: New power resource
[    0.899557] ACPI: \_SB_.PCI0.GPP1.P0NV: New power resource
[    0.900025] ACPI: \_SB_.PCI0.GPP5.PWRS: New power resource
[    0.900538] ACPI: \_SB_.PCI0.GPP5.UP00.PWRS: New power resource
[    0.901009] ACPI: \_SB_.PCI0.GPP5.UP00.DP00.PWRS: New power resource
[    0.902088] ACPI: \_SB_.PCI0.GPP5.UP00.DP08.PWRS: New power resource
[    0.902478] ACPI: \_SB_.PCI0.GPP5.UP00.DP08.EP00.PWRS: New power resour=
ce
[    0.902917] ACPI: \_SB_.PCI0.GPP5.UP00.DP10.PWRS: New power resource
[    0.903558] ACPI: \_SB_.PCI0.GPP5.UP00.DP10.WN00.PWRS: New power resour=
ce
[    0.904033] ACPI: \_SB_.PCI0.GPP5.UP00.DP18.PWRS: New power resource
[    0.904503] ACPI: \_SB_.PCI0.GPP5.UP00.DP18.LN00.PWRS: New power resour=
ce
[    0.904981] ACPI: \_SB_.PCI0.GPP5.UP00.DP20.PWRS: New power resource
[    0.906058] ACPI: \_SB_.PCI0.GPP5.UP00.DP28.PWRS: New power resource
[    0.906841] ACPI: \_SB_.PCI0.GPP5.UP00.DP28.EP00.PWRS: New power resour=
ce
[    0.907315] ACPI: \_SB_.PCI0.GPP5.UP00.DP30.PWRS: New power resource
[    0.908099] ACPI: \_SB_.PCI0.GPP5.UP00.DP30.EP00.PWRS: New power resour=
ce
[    0.908572] ACPI: \_SB_.PCI0.GPP5.UP00.DP38.PWRS: New power resource
[    0.909351] ACPI: \_SB_.PCI0.GPP5.UP00.DP38.EP00.PWRS: New power resour=
ce
[    0.909830] ACPI: \_SB_.PCI0.GPP5.UP00.DP40.PWRS: New power resource
[    0.910609] ACPI: \_SB_.PCI0.GPP5.UP00.DP40.EP00.PWRS: New power resour=
ce
[    0.911086] ACPI: \_SB_.PCI0.GPP5.UP00.DP48.PWRS: New power resource
[    0.911481] ACPI: \_SB_.PCI0.GPP5.UP00.DP48.EP00.PWRS: New power resour=
ce
[    0.911913] ACPI: \_SB_.PCI0.GPP5.UP00.DP50.PWRS: New power resource
[    0.912306] ACPI: \_SB_.PCI0.GPP5.UP00.DP50.EP00.PWRS: New power resour=
ce
[    0.912738] ACPI: \_SB_.PCI0.GPP5.UP00.DP58.PWRS: New power resource
[    0.913132] ACPI: \_SB_.PCI0.GPP5.UP00.DP58.EP00.PWRS: New power resour=
ce
[    0.913567] ACPI: \_SB_.PCI0.GPP5.UP00.DP60.PWRS: New power resource
[    0.914032] ACPI: \_SB_.PCI0.GPP5.UP00.DP60.XH00.PWRS: New power resour=
ce
[    0.922383] ACPI: \_SB_.PCI0.GPP5.UP00.DP68.PWRS: New power resource
[    0.922845] ACPI: \_SB_.PCI0.GPP5.UP00.DP68.SA00.PWRS: New power resour=
ce
[    0.924571] ACPI: \_SB_.PCI0.GPP6.PWRS: New power resource
[    0.925985] ACPI: \_SB_.PCI0.GPP6.U4UP.PWRS: New power resource
[    0.926958] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P0.PWRS: New power resource
[    0.927840] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P0.UP0D.PWRS: New power resour=
ce
[    0.929287] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P1.PWRS: New power resource
[    0.930420] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P1.UP1D.PWRS: New power resour=
ce
[    0.931365] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P2.PWRS: New power resource
[    0.932242] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P2.UXHC.PWRS: New power resour=
ce
[    0.935256] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P3.PWRS: New power resource
[    0.936146] ACPI: \_SB_.PCI0.GPP6.U4UP.U4P3.UHI0.PWRS: New power resour=
ce
[    0.944769] ACPI: \_SB_.PRWL: New power resource
[    0.944808] ACPI: \_SB_.PRWB: New power resource
[    0.946554] ACPI: PCI Root Bridge [PCI0] (domain 0000 [bus 00-ff])
[    0.946561] acpi PNP0A08:00: _OSC: OS supports [ExtendedConfig ASPM Clo=
ckPM Segments MSI EDR HPX-Type3]
[    0.946804] acpi PNP0A08:00: _OSC: OS now controls [PCIeHotplug SHPCHot=
plug PME AER PCIeCapability LTR DPC]
[    0.947876] PCI host bridge to bus 0000:00
[    0.947882] pci_bus 0000:00: root bus resource [io  0x0000-0x03af windo=
w]
[    0.947886] pci_bus 0000:00: root bus resource [io  0x03e0-0x0cf7 windo=
w]
[    0.947889] pci_bus 0000:00: root bus resource [io  0x03b0-0x03df windo=
w]
[    0.947893] pci_bus 0000:00: root bus resource [io  0x0d00-0xffff windo=
w]
[    0.947897] pci_bus 0000:00: root bus resource [mem 0x000a0000-0x000dff=
ff window]
[    0.947901] pci_bus 0000:00: root bus resource [mem 0xf2000000-0xf6ffff=
ff window]
[    0.947904] pci_bus 0000:00: root bus resource [mem 0xf0000000-0xf1ffff=
ff window]
[    0.947908] pci_bus 0000:00: root bus resource [mem 0xa0000000-0xdfffff=
ff window]
[    0.947912] pci_bus 0000:00: root bus resource [mem 0x1060000000-0xfcff=
ffffff window]
[    0.947916] pci_bus 0000:00: root bus resource [bus 00-ff]
[    0.947919] acpi PNP0A08:00: OS native features: SHPCHotplug+ PCIeHotpl=
ug+ PME+ AER+ DPC+ LTR+
[    0.971370] pci 0000:00:00.0: [1022:14e8] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.971610] pci 0000:00:00.2: [1022:14e9] type 00 class 0x080600 conven=
tional PCI endpoint
[    0.971763] pci 0000:00:01.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.971912] pci 0000:00:01.2: [1022:14ed] type 01 class 0x060400 PCIe R=
oot Port
[    0.971932] pci 0000:00:01.2: PCI bridge to [bus 01]
[    0.971940] pci 0000:00:01.2:   bridge window [mem 0xddb00000-0xddbffff=
f]
[    0.972033] pci 0000:00:01.2: PME# supported from D0 D3hot D3cold
[    0.972244] pci 0000:00:02.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.972390] pci 0000:00:02.1: [1022:14ee] type 01 class 0x060400 PCIe R=
oot Port
[    0.972412] pci 0000:00:02.1: PCI bridge to [bus 02-0d]
[    0.972419] pci 0000:00:02.1:   bridge window [io  0xf000-0xffff]
[    0.972424] pci 0000:00:02.1:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    0.972525] pci 0000:00:02.1: PME# supported from D0 D3hot D3cold
[    0.974557] pci 0000:00:02.2: [1022:14ee] type 01 class 0x060400 PCIe R=
oot Port
[    0.974577] pci 0000:00:02.2: PCI bridge to [bus 0e-71]
[    0.974583] pci 0000:00:02.2:   bridge window [io  0x8000-0xdfff]
[    0.974588] pci 0000:00:02.2:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    0.974597] pci 0000:00:02.2:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    0.974678] pci 0000:00:02.2: PME# supported from D0 D3hot D3cold
[    0.999526] pci 0000:00:03.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.999683] pci 0000:00:04.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.999817] pci 0000:00:08.0: [1022:14ea] type 00 class 0x060000 conven=
tional PCI endpoint
[    0.999941] pci 0000:00:08.1: [1022:14eb] type 01 class 0x060400 PCIe R=
oot Port
[    0.999957] pci 0000:00:08.1: PCI bridge to [bus 72]
[    0.999963] pci 0000:00:08.1:   bridge window [io  0xe000-0xefff]
[    0.999967] pci 0000:00:08.1:   bridge window [mem 0xdd200000-0xdd7ffff=
f]
[    0.999975] pci 0000:00:08.1:   bridge window [mem 0xf800000000-0xf80ff=
fffff 64bit pref]
[    0.999984] pci 0000:00:08.1: enabling Extended Tags
[    1.000026] pci 0000:00:08.1: PME# supported from D0 D3hot D3cold
[    1.001150] pci 0000:00:08.2: [1022:14eb] type 01 class 0x060400 PCIe R=
oot Port
[    1.001184] pci 0000:00:08.2: PCI bridge to [bus 73]
[    1.001190] pci 0000:00:08.2:   bridge window [mem 0xdda00000-0xddaffff=
f]
[    1.001198] pci 0000:00:08.2:   bridge window [mem 0xf810000000-0xf8100=
fffff 64bit pref]
[    1.001207] pci 0000:00:08.2: enabling Extended Tags
[    1.001249] pci 0000:00:08.2: PME# supported from D0 D3hot D3cold
[    1.001398] pci 0000:00:08.3: [1022:14eb] type 01 class 0x060400 PCIe R=
oot Port
[    1.001415] pci 0000:00:08.3: PCI bridge to [bus 74]
[    1.001421] pci 0000:00:08.3:   bridge window [mem 0xdd800000-0xdd9ffff=
f]
[    1.001434] pci 0000:00:08.3: enabling Extended Tags
[    1.001475] pci 0000:00:08.3: PME# supported from D0 D3hot D3cold
[    1.001658] pci 0000:00:14.0: [1022:790b] type 00 class 0x0c0500 conven=
tional PCI endpoint
[    1.001814] pci 0000:00:14.3: [1022:790e] type 00 class 0x060100 conven=
tional PCI endpoint
[    1.001986] pci 0000:00:18.0: [1022:14f0] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.002039] pci 0000:00:18.1: [1022:14f1] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.002091] pci 0000:00:18.2: [1022:14f2] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.002143] pci 0000:00:18.3: [1022:14f3] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.002194] pci 0000:00:18.4: [1022:14f4] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.002247] pci 0000:00:18.5: [1022:14f5] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.002299] pci 0000:00:18.6: [1022:14f6] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.002349] pci 0000:00:18.7: [1022:14f7] type 00 class 0x060000 conven=
tional PCI endpoint
[    1.002510] pci 0000:01:00.0: [144d:a80a] type 00 class 0x010802 PCIe E=
ndpoint
[    1.002546] pci 0000:01:00.0: BAR 0 [mem 0xddb00000-0xddb03fff 64bit]
[    1.002834] pci 0000:00:01.2: PCI bridge to [bus 01]
[    1.002968] pci 0000:02:00.0: [1022:43f4] type 01 class 0x060400 PCIe S=
witch Upstream Port
[    1.003092] pci 0000:02:00.0: PCI bridge to [bus 03-0d]
[    1.003100] pci 0000:02:00.0:   bridge window [io  0xf000-0xffff]
[    1.003105] pci 0000:02:00.0:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    1.003128] pci 0000:02:00.0: enabling Extended Tags
[    1.003199] pci 0000:02:00.0: PME# supported from D0 D3hot D3cold
[    1.005936] pci 0000:00:02.1: PCI bridge to [bus 02-0d]
[    1.006173] pci 0000:03:00.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.006201] pci 0000:03:00.0: PCI bridge to [bus 04]
[    1.006230] pci 0000:03:00.0: enabling Extended Tags
[    1.006309] pci 0000:03:00.0: PME# supported from D0 D3hot D3cold
[    1.006563] pci 0000:03:02.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.006591] pci 0000:03:02.0: PCI bridge to [bus 05]
[    1.006598] pci 0000:03:02.0:   bridge window [io  0xf000-0xffff]
[    1.006603] pci 0000:03:02.0:   bridge window [mem 0xdd000000-0xdd0ffff=
f]
[    1.006627] pci 0000:03:02.0: enabling Extended Tags
[    1.006702] pci 0000:03:02.0: PME# supported from D0 D3hot D3cold
[    1.008650] pci 0000:03:03.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.008678] pci 0000:03:03.0: PCI bridge to [bus 06]
[    1.008687] pci 0000:03:03.0:   bridge window [mem 0xdca00000-0xdccffff=
f]
[    1.008711] pci 0000:03:03.0: enabling Extended Tags
[    1.008786] pci 0000:03:03.0: PME# supported from D0 D3hot D3cold
[    1.010728] pci 0000:03:04.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.010756] pci 0000:03:04.0: PCI bridge to [bus 07]
[    1.010785] pci 0000:03:04.0: enabling Extended Tags
[    1.010863] pci 0000:03:04.0: PME# supported from D0 D3hot D3cold
[    1.011112] pci 0000:03:05.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.011139] pci 0000:03:05.0: PCI bridge to [bus 08]
[    1.011169] pci 0000:03:05.0: enabling Extended Tags
[    1.011246] pci 0000:03:05.0: PME# supported from D0 D3hot D3cold
[    1.011495] pci 0000:03:06.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.011522] pci 0000:03:06.0: PCI bridge to [bus 09]
[    1.011552] pci 0000:03:06.0: enabling Extended Tags
[    1.011629] pci 0000:03:06.0: PME# supported from D0 D3hot D3cold
[    1.011880] pci 0000:03:07.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.011907] pci 0000:03:07.0: PCI bridge to [bus 0a]
[    1.011937] pci 0000:03:07.0: enabling Extended Tags
[    1.012014] pci 0000:03:07.0: PME# supported from D0 D3hot D3cold
[    1.012266] pci 0000:03:08.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.012293] pci 0000:03:08.0: PCI bridge to [bus 0b]
[    1.012323] pci 0000:03:08.0: enabling Extended Tags
[    1.012400] pci 0000:03:08.0: PME# supported from D0 D3hot D3cold
[    1.012652] pci 0000:03:0c.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.012679] pci 0000:03:0c.0: PCI bridge to [bus 0c]
[    1.012687] pci 0000:03:0c.0:   bridge window [mem 0xdcf00000-0xdcfffff=
f]
[    1.012710] pci 0000:03:0c.0: enabling Extended Tags
[    1.012762] pci 0000:03:0c.0: PME# supported from D0 D3hot D3cold
[    1.014697] pci 0000:03:0d.0: [1022:43f5] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.014725] pci 0000:03:0d.0: PCI bridge to [bus 0d]
[    1.014733] pci 0000:03:0d.0:   bridge window [mem 0xdce00000-0xdceffff=
f]
[    1.014756] pci 0000:03:0d.0: enabling Extended Tags
[    1.014808] pci 0000:03:0d.0: PME# supported from D0 D3hot D3cold
[    1.016613] pci 0000:02:00.0: PCI bridge to [bus 03-0d]
[    1.016691] pci 0000:03:00.0: PCI bridge to [bus 04]
[    1.016825] pci 0000:05:00.0: [10ec:8125] type 00 class 0x020000 PCIe E=
ndpoint
[    1.016896] pci 0000:05:00.0: BAR 0 [io  0xf000-0xf0ff]
[    1.016904] pci 0000:05:00.0: BAR 2 [mem 0xdd000000-0xdd00ffff 64bit]
[    1.016911] pci 0000:05:00.0: BAR 4 [mem 0xdd010000-0xdd013fff 64bit]
[    1.017068] pci 0000:05:00.0: supports D1 D2
[    1.017071] pci 0000:05:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.033037] pci 0000:03:02.0: PCI bridge to [bus 05]
[    1.033217] pci 0000:06:00.0: [14c3:7925] type 00 class 0x028000 PCIe E=
ndpoint
[    1.033301] pci 0000:06:00.0: BAR 0 [mem 0xdca00000-0xdcbfffff 64bit]
[    1.033311] pci 0000:06:00.0: BAR 2 [mem 0xdcc00000-0xdcc07fff 64bit]
[    1.033464] pci 0000:06:00.0: PME# supported from D0 D3hot D3cold
[    1.053040] pci 0000:03:03.0: PCI bridge to [bus 06]
[    1.053160] pci 0000:03:04.0: PCI bridge to [bus 07]
[    1.053272] pci 0000:03:05.0: PCI bridge to [bus 08]
[    1.053387] pci 0000:03:06.0: PCI bridge to [bus 09]
[    1.053498] pci 0000:03:07.0: PCI bridge to [bus 0a]
[    1.053610] pci 0000:03:08.0: PCI bridge to [bus 0b]
[    1.053749] pci 0000:0c:00.0: [1022:43fc] type 00 class 0x0c0330 PCIe L=
egacy Endpoint
[    1.053801] pci 0000:0c:00.0: BAR 0 [mem 0xdcf00000-0xdcf07fff 64bit]
[    1.053821] pci 0000:0c:00.0: enabling Extended Tags
[    1.053901] pci 0000:0c:00.0: PME# supported from D0 D3hot D3cold
[    1.055603] pci 0000:03:0c.0: PCI bridge to [bus 0c]
[    1.055718] pci 0000:0d:00.0: [1022:43f6] type 00 class 0x010601 PCIe L=
egacy Endpoint
[    1.055768] pci 0000:0d:00.0: BAR 5 [mem 0xdce80000-0xdce803ff]
[    1.055773] pci 0000:0d:00.0: ROM [mem 0xdce00000-0xdce7ffff pref]
[    1.055783] pci 0000:0d:00.0: enabling Extended Tags
[    1.055840] pci 0000:0d:00.0: PME# supported from D0 D3hot D3cold
[    1.057092] pci 0000:03:0d.0: PCI bridge to [bus 0d]
[    1.057316] pci 0000:0e:00.0: [1b21:2421] type 01 class 0x060400 PCIe S=
witch Upstream Port
[    1.057347] pci 0000:0e:00.0: PCI bridge to [bus 0f-71]
[    1.057355] pci 0000:0e:00.0:   bridge window [io  0x8000-0xdfff]
[    1.057361] pci 0000:0e:00.0:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    1.057374] pci 0000:0e:00.0:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    1.057472] pci 0000:0e:00.0: PME# supported from D0 D3hot D3cold
[    1.122513] pci 0000:00:02.2: PCI bridge to [bus 0e-71]
[    1.122728] pci 0000:0f:00.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.122759] pci 0000:0f:00.0: PCI bridge to [bus 10-3f]
[    1.122767] pci 0000:0f:00.0:   bridge window [io  0xb000-0xdfff]
[    1.122773] pci 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[    1.122786] pci 0000:0f:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[    1.123010] pci 0000:0f:00.0: PME# supported from D0 D3hot D3cold
[    1.145129] pci 0000:0f:01.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.145161] pci 0000:0f:01.0: PCI bridge to [bus 40-6f]
[    1.145170] pci 0000:0f:01.0:   bridge window [io  0x8000-0xafff]
[    1.145175] pci 0000:0f:01.0:   bridge window [mem 0xac000000-0xc3fffff=
f]
[    1.145188] pci 0000:0f:01.0:   bridge window [mem 0xb800000000-0xd7fff=
fffff 64bit pref]
[    1.145410] pci 0000:0f:01.0: PME# supported from D0 D3hot D3cold
[    1.157568] pci 0000:0f:02.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.157597] pci 0000:0f:02.0: PCI bridge to [bus 70]
[    1.157605] pci 0000:0f:02.0:   bridge window [mem 0xdc400000-0xdc7ffff=
f]
[    1.157688] pci 0000:0f:02.0: PME# supported from D0 D3hot D3cold
[    1.182288] pci 0000:0f:03.0: [1b21:2423] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.182320] pci 0000:0f:03.0: PCI bridge to [bus 71]
[    1.182329] pci 0000:0f:03.0:   bridge window [mem 0xdc000000-0xdc3ffff=
f]
[    1.182424] pci 0000:0f:03.0: PME# supported from D0 D3hot D3cold
[    1.206988] pci 0000:0e:00.0: PCI bridge to [bus 0f-71]
[    1.207260] pci 0000:10:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Upstream Port
[    1.207313] pci 0000:10:00.0: PCI bridge to [bus 11-16]
[    1.207561] pci 0000:10:00.0: supports D1 D2
[    1.207564] pci 0000:10:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.218832] pci 0000:10:00.0: 2.000 Gb/s available PCIe bandwidth, limi=
ted by 2.5 GT/s PCIe x1 link at 0000:0f:00.0 (capable of 8.000 Gb/s with 2=
.5 GT/s PCIe x4 link)
[    1.219018] pci 0000:0f:00.0: PCI bridge to [bus 10-3f]
[    1.219213] pci 0000:11:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.219267] pci 0000:11:00.0: PCI bridge to [bus 12]
[    1.219526] pci 0000:11:00.0: supports D1 D2
[    1.219529] pci 0000:11:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.220002] pci 0000:11:01.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.220056] pci 0000:11:01.0: PCI bridge to [bus 13]
[    1.220314] pci 0000:11:01.0: supports D1 D2
[    1.220317] pci 0000:11:01.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.220828] pci 0000:11:02.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.220885] pci 0000:11:02.0: PCI bridge to [bus 14]
[    1.221161] pci 0000:11:02.0: supports D1 D2
[    1.221164] pci 0000:11:02.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.221676] pci 0000:11:03.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.221730] pci 0000:11:03.0: PCI bridge to [bus 15]
[    1.221988] pci 0000:11:03.0: supports D1 D2
[    1.221991] pci 0000:11:03.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.222463] pci 0000:11:04.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[    1.222517] pci 0000:11:04.0: PCI bridge to [bus 16]
[    1.222781] pci 0000:11:04.0: supports D1 D2
[    1.222784] pci 0000:11:04.0: PME# supported from D0 D1 D2 D3hot D3cold
[    1.223208] pci 0000:10:00.0: PCI bridge to [bus 11-16]
[    1.223302] pci 0000:11:00.0: PCI bridge to [bus 12]
[    1.223400] pci 0000:11:01.0: PCI bridge to [bus 13]
[    1.223498] pci 0000:11:02.0: PCI bridge to [bus 14]
[    1.223594] pci 0000:11:03.0: PCI bridge to [bus 15]
[    1.223716] pci 0000:11:04.0: PCI bridge to [bus 16]
[    1.223980] pci 0000:0f:01.0: PCI bridge to [bus 40-6f]
[    1.224085] pci 0000:70:00.0: [1b21:2426] type 00 class 0x0c0330 PCIe L=
egacy Endpoint
[    1.224125] pci 0000:70:00.0: BAR 0 [mem 0xdc400000-0xdc407fff 64bit]
[    1.224198] pci 0000:70:00.0: PME# supported from D0 D3hot D3cold
[    1.235359] pci 0000:0f:02.0: PCI bridge to [bus 70]
[    1.235530] pci 0000:71:00.0: [1b21:2425] type 00 class 0x0c0340 PCIe L=
egacy Endpoint
[    1.235574] pci 0000:71:00.0: BAR 0 [mem 0xdc000000-0xdc03ffff 64bit]
[    1.235580] pci 0000:71:00.0: BAR 2 [mem 0xdc040000-0xdc04ffff 64bit]
[    1.235661] pci 0000:71:00.0: PME# supported from D0 D3hot D3cold
[    1.247060] pci 0000:0f:03.0: PCI bridge to [bus 71]
[    1.247472] pci 0000:72:00.0: [1002:15bf] type 00 class 0x030000 PCIe L=
egacy Endpoint
[    1.247502] pci 0000:72:00.0: BAR 0 [mem 0xf800000000-0xf80fffffff 64bi=
t pref]
[    1.247507] pci 0000:72:00.0: BAR 2 [mem 0xdd200000-0xdd3fffff 64bit pr=
ef]
[    1.247512] pci 0000:72:00.0: BAR 4 [io  0xe000-0xe0ff]
[    1.247516] pci 0000:72:00.0: BAR 5 [mem 0xdd700000-0xdd77ffff]
[    1.247523] pci 0000:72:00.0: enabling Extended Tags
[    1.247590] pci 0000:72:00.0: PME# supported from D1 D2 D3hot D3cold
[    1.247792] pci 0000:72:00.1: [1002:1640] type 00 class 0x040300 PCIe L=
egacy Endpoint
[    1.247819] pci 0000:72:00.1: BAR 0 [mem 0xdd788000-0xdd78bfff]
[    1.247831] pci 0000:72:00.1: enabling Extended Tags
[    1.247873] pci 0000:72:00.1: PME# supported from D1 D2 D3hot D3cold
[    1.248019] pci 0000:72:00.2: [1022:15c7] type 00 class 0x108000 PCIe E=
ndpoint
[    1.248053] pci 0000:72:00.2: BAR 2 [mem 0xdd600000-0xdd6fffff]
[    1.248061] pci 0000:72:00.2: BAR 5 [mem 0xdd78c000-0xdd78dfff]
[    1.248075] pci 0000:72:00.2: enabling Extended Tags
[    1.248225] pci 0000:72:00.3: [1022:15b9] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.248259] pci 0000:72:00.3: BAR 0 [mem 0xdd500000-0xdd5fffff 64bit]
[    1.248272] pci 0000:72:00.3: enabling Extended Tags
[    1.248325] pci 0000:72:00.3: PME# supported from D0 D3hot D3cold
[    1.248495] pci 0000:72:00.4: [1022:15ba] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.248530] pci 0000:72:00.4: BAR 0 [mem 0xdd400000-0xdd4fffff 64bit]
[    1.248542] pci 0000:72:00.4: enabling Extended Tags
[    1.248595] pci 0000:72:00.4: PME# supported from D0 D3hot D3cold
[    1.248755] pci 0000:72:00.6: [1022:15e3] type 00 class 0x040300 PCIe E=
ndpoint
[    1.248788] pci 0000:72:00.6: BAR 0 [mem 0xdd780000-0xdd787fff]
[    1.248800] pci 0000:72:00.6: enabling Extended Tags
[    1.248850] pci 0000:72:00.6: PME# supported from D0 D3hot D3cold
[    1.249042] pci 0000:00:08.1: PCI bridge to [bus 72]
[    1.249122] pci 0000:73:00.0: [1022:14ec] type 00 class 0x130000 PCIe E=
ndpoint
[    1.249163] pci 0000:73:00.0: enabling Extended Tags
[    1.249227] pci 0000:73:00.0: PME# supported from D3hot D3cold
[    1.249370] pci 0000:73:00.1: [1022:1502] type 00 class 0x118000 PCIe E=
ndpoint
[    1.249406] pci 0000:73:00.1: BAR 0 [mem 0xdda00000-0xdda7ffff]
[    1.249410] pci 0000:73:00.1: BAR 1 [mem 0xddac0000-0xddac1fff]
[    1.249414] pci 0000:73:00.1: BAR 2 [mem 0xf810000000-0xf81003ffff 64bi=
t pref]
[    1.249419] pci 0000:73:00.1: BAR 4 [mem 0xdda80000-0xddabffff]
[    1.249427] pci 0000:73:00.1: enabling Extended Tags
[    1.249608] pci 0000:00:08.2: PCI bridge to [bus 73]
[    1.249714] pci 0000:74:00.0: [1022:14ec] type 00 class 0x130000 PCIe E=
ndpoint
[    1.249749] pci 0000:74:00.0: enabling Extended Tags
[    1.249907] pci 0000:74:00.3: [1022:15c0] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.249936] pci 0000:74:00.3: BAR 0 [mem 0xdd900000-0xdd9fffff 64bit]
[    1.249947] pci 0000:74:00.3: enabling Extended Tags
[    1.249991] pci 0000:74:00.3: PME# supported from D0 D3hot D3cold
[    1.250140] pci 0000:74:00.4: [1022:15c1] type 00 class 0x0c0330 PCIe E=
ndpoint
[    1.250169] pci 0000:74:00.4: BAR 0 [mem 0xdd800000-0xdd8fffff 64bit]
[    1.250180] pci 0000:74:00.4: enabling Extended Tags
[    1.250225] pci 0000:74:00.4: PME# supported from D0 D3hot D3cold
[    1.250386] pci 0000:00:08.3: PCI bridge to [bus 74]
[    1.250535] pci_bus 0000:00: on NUMA node 0
[    1.260071] pci 0000:03:00.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.262025] pci 0000:03:04.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.262532] pci 0000:03:05.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.263110] pci 0000:03:06.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.263685] pci 0000:03:07.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.264261] pci 0000:03:08.0: [Firmware Bug]: ACPI status differs from =
reality
[    1.272412] ACPI: PCI: Interrupt link LNKA configured for IRQ 0
[    1.272502] ACPI: PCI: Interrupt link LNKB configured for IRQ 0
[    1.272583] ACPI: PCI: Interrupt link LNKC configured for IRQ 0
[    1.272678] ACPI: PCI: Interrupt link LNKD configured for IRQ 0
[    1.272767] ACPI: PCI: Interrupt link LNKE configured for IRQ 0
[    1.272842] ACPI: PCI: Interrupt link LNKF configured for IRQ 0
[    1.272918] ACPI: PCI: Interrupt link LNKG configured for IRQ 0
[    1.273124] ACPI: PCI: Interrupt link LNKH configured for IRQ 0
[    1.275470] iommu: Default domain type: Passthrough
[    1.275470] SCSI subsystem initialized
[    1.275470] libata version 3.00 loaded.
[    1.275470] ACPI: bus type USB registered
[    1.275470] usbcore: registered new interface driver usbfs
[    1.275470] usbcore: registered new interface driver hub
[    1.275470] usbcore: registered new device driver usb
[    1.320708] efivars: Registered efivars operations
[    1.320708] Advanced Linux Sound Architecture Driver Initialized.
[    1.320708] PCI: Using ACPI for IRQ routing
[    1.330173] PCI: pci_cache_line_size set to 64 bytes
[    1.330295] e820: register RAM buffer resource [mem 0x099ff000-0x0bffff=
ff]
[    1.330299] e820: register RAM buffer resource [mem 0x0a200000-0x0bffff=
ff]
[    1.330303] e820: register RAM buffer resource [mem 0x0b000000-0x0bffff=
ff]
[    1.330306] e820: register RAM buffer resource [mem 0x8156b000-0x83ffff=
ff]
[    1.330309] e820: register RAM buffer resource [mem 0x82861000-0x83ffff=
ff]
[    1.330312] e820: register RAM buffer resource [mem 0x87c2c000-0x87ffff=
ff]
[    1.330316] e820: register RAM buffer resource [mem 0x988ba000-0x9bffff=
ff]
[    1.330319] e820: register RAM buffer resource [mem 0x99e84000-0x9bffff=
ff]
[    1.330322] e820: register RAM buffer resource [mem 0x99ffa000-0x9bffff=
ff]
[    1.330326] e820: register RAM buffer resource [mem 0x9a000000-0x9bffff=
ff]
[    1.330329] e820: register RAM buffer resource [mem 0xfde300000-0xfdfff=
ffff]
[    1.330349] pci 0000:72:00.0: vgaarb: setting as boot VGA device
[    1.330349] pci 0000:72:00.0: vgaarb: bridge control possible
[    1.330349] pci 0000:72:00.0: vgaarb: VGA device added: decodes=3Dio+me=
m,owns=3Dnone,locks=3Dnone
[    1.330349] vgaarb: loaded
[    1.330349] hpet0: at MMIO 0xfed00000, IRQs 2, 8, 0
[    1.330349] hpet0: 3 comparators, 32-bit 14.318180 MHz counter
[    1.330349] clocksource: Switched to clocksource tsc-early
[    1.330349] acpi PNP0C01:00: Reserved [mem 0xe0000000-0xefffffff]
[    1.330349] acpi PNP0C02:00: Could not reserve [mem 0xf7500000-0xf757ff=
ff]
[    1.330349] acpi PNP0C02:01: Reserved [mem 0xfe0000000-0x105fffffff]
[    1.330349] acpi PNP0C02:02: Reserved [io  0x0a00-0x0a2f]
[    1.330349] acpi PNP0C02:02: Reserved [io  0x0a30-0x0a3f]
[    1.330349] acpi PNP0C02:02: Reserved [io  0x0a40-0x0a4f]
[    1.330349] acpi PNP0C02:02: Reserved [mem 0xfe100000-0xfe11ffff]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0010-0x001f]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0022-0x003f]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0063]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0065]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0067-0x006f]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0072-0x007f]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0080]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0084-0x0086]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0088]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x008c-0x008e]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x0090-0x009f]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x00a2-0x00bf]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x00b1]
[    1.330349] acpi PNP0C02:03: Skipped [io  0x00e0-0x00ef]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x04d0-0x04d1]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x040b]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x04d6]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0c00-0x0c01]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0c14]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0c50-0x0c51]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0c52]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0c6c]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0c6f]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0cd8-0x0cdf]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0800-0x089f]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0b00-0x0b0f]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0b20-0x0b3f]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0900-0x090f]
[    1.330349] acpi PNP0C02:03: Reserved [io  0x0910-0x091f]
[    1.330349] acpi PNP0C02:03: Reserved [mem 0xfedc0000-0xfedc0fff]
[    1.330349] acpi PNP0C02:03: Reserved [mem 0xfee00000-0xfee00fff]
[    1.330349] acpi PNP0C02:03: Reserved [mem 0xfec10000-0xfec10fff]
[    1.330349] acpi PNP0C02:03: Reserved [mem 0xfeb00000-0xfeb00fff]
[    1.330349] acpi PNP0C02:03: Reserved [mem 0xff000000-0xffffffff]
[    1.330349] pnp: PnP ACPI init
[    1.334688] pnp: PnP ACPI: found 0 devices
[    1.342593] clocksource: acpi_pm: mask: 0xffffff max_cycles: 0xffffff, =
max_idle_ns: 2085701024 ns
[    1.342699] NET: Registered PF_INET protocol family
[    1.342867] IP idents hash table entries: 262144 (order: 9, 2097152 byt=
es, linear)
[    1.344816] tcp_listen_portaddr_hash hash table entries: 32768 (order: =
7, 524288 bytes, linear)
[    1.344842] Table-perturb hash table entries: 65536 (order: 6, 262144 b=
ytes, linear)
[    1.344848] TCP established hash table entries: 524288 (order: 10, 4194=
304 bytes, linear)
[    1.345194] TCP bind hash table entries: 65536 (order: 9, 2097152 bytes=
, linear)
[    1.345369] TCP: Hash tables configured (established 524288 bind 65536)
[    1.345417] UDP hash table entries: 32768 (order: 9, 2097152 bytes, lin=
ear)
[    1.345667] NET: Registered PF_UNIX/PF_LOCAL protocol family
[    1.345783] RPC: Registered named UNIX socket transport module.
[    1.345786] RPC: Registered udp transport module.
[    1.345789] RPC: Registered tcp transport module.
[    1.345791] RPC: Registered tcp-with-tls transport module.
[    1.345794] RPC: Registered tcp NFSv4.1 backchannel transport module.
[    1.346060] pci 0000:11:01.0: bridge window [io  0x1000-0x0fff] to [bus=
 13] add_size 1000
[    1.346065] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 13] add_size 200000 add_align 100000
[    1.346071] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 13] add_size 200000 add_align 100000
[    1.346076] pci 0000:11:02.0: bridge window [io  0x1000-0x0fff] to [bus=
 14] add_size 1000
[    1.346081] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 14] add_size 200000 add_align 100000
[    1.346086] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 14] add_size 200000 add_align 100000
[    1.346092] pci 0000:11:03.0: bridge window [io  0x1000-0x0fff] to [bus=
 15] add_size 1000
[    1.346096] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 15] add_size 200000 add_align 100000
[    1.346101] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 15] add_size 200000 add_align 100000
[    1.346107] pci 0000:10:00.0: bridge window [io  0x1000-0x0fff] to [bus=
 11-16] add_size 3000
[    1.346114] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 11-16] add_size 600000 add_align 100000
[    1.346121] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 11-16] add_size 600000 add_align 100000
[    1.346134] pci 0000:00:01.2: PCI bridge to [bus 01]
[    1.346145] pci 0000:00:01.2:   bridge window [mem 0xddb00000-0xddbffff=
f]
[    1.346174] pci 0000:03:00.0: PCI bridge to [bus 04]
[    1.346192] pci 0000:03:02.0: PCI bridge to [bus 05]
[    1.346196] pci 0000:03:02.0:   bridge window [io  0xf000-0xffff]
[    1.346213] pci 0000:03:02.0:   bridge window [mem 0xdd000000-0xdd0ffff=
f]
[    1.346227] pci 0000:03:03.0: PCI bridge to [bus 06]
[    1.346233] pci 0000:03:03.0:   bridge window [mem 0xdca00000-0xdccffff=
f]
[    1.346242] pci 0000:03:04.0: PCI bridge to [bus 07]
[    1.346253] pci 0000:03:05.0: PCI bridge to [bus 08]
[    1.346265] pci 0000:03:06.0: PCI bridge to [bus 09]
[    1.346276] pci 0000:03:07.0: PCI bridge to [bus 0a]
[    1.346287] pci 0000:03:08.0: PCI bridge to [bus 0b]
[    1.346298] pci 0000:03:0c.0: PCI bridge to [bus 0c]
[    1.346304] pci 0000:03:0c.0:   bridge window [mem 0xdcf00000-0xdcfffff=
f]
[    1.346313] pci 0000:03:0d.0: PCI bridge to [bus 0d]
[    1.346319] pci 0000:03:0d.0:   bridge window [mem 0xdce00000-0xdceffff=
f]
[    1.346328] pci 0000:02:00.0: PCI bridge to [bus 03-0d]
[    1.346332] pci 0000:02:00.0:   bridge window [io  0xf000-0xffff]
[    1.346338] pci 0000:02:00.0:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    1.346347] pci 0000:00:02.1: PCI bridge to [bus 02-0d]
[    1.346350] pci 0000:00:02.1:   bridge window [io  0xf000-0xffff]
[    1.346355] pci 0000:00:02.1:   bridge window [mem 0xdca00000-0xdd0ffff=
f]
[    1.346385] pci 0000:10:00.0: bridge window [mem 0xc4000000-0xc45fffff]=
: assigned
[    1.346390] pci 0000:10:00.0: bridge window [mem 0xd800000000-0xd8005ff=
fff 64bit pref]: assigned
[    1.346394] pci 0000:10:00.0: bridge window [io  0xb000-0xdfff]: assign=
ed
[    1.346402] pci 0000:11:01.0: bridge window [mem 0xc4000000-0xc41fffff]=
: assigned
[    1.346406] pci 0000:11:01.0: bridge window [mem 0xd800000000-0xd8001ff=
fff 64bit pref]: assigned
[    1.346411] pci 0000:11:02.0: bridge window [mem 0xc4200000-0xc43fffff]=
: assigned
[    1.346415] pci 0000:11:02.0: bridge window [mem 0xd800200000-0xd8003ff=
fff 64bit pref]: assigned
[    1.346419] pci 0000:11:03.0: bridge window [mem 0xc4400000-0xc45fffff]=
: assigned
[    1.346423] pci 0000:11:03.0: bridge window [mem 0xd800400000-0xd8005ff=
fff 64bit pref]: assigned
[    1.346428] pci 0000:11:01.0: bridge window [io  0xb000-0xbfff]: assign=
ed
[    1.346431] pci 0000:11:02.0: bridge window [io  0xc000-0xcfff]: assign=
ed
[    1.346435] pci 0000:11:03.0: bridge window [io  0xd000-0xdfff]: assign=
ed
[    1.346441] pci 0000:11:00.0: PCI bridge to [bus 12]
[    1.346471] pci 0000:11:01.0: PCI bridge to [bus 13]
[    1.346476] pci 0000:11:01.0:   bridge window [io  0xb000-0xbfff]
[    1.346485] pci 0000:11:01.0:   bridge window [mem 0xc4000000-0xc41ffff=
f]
[    1.346493] pci 0000:11:01.0:   bridge window [mem 0xd800000000-0xd8001=
fffff 64bit pref]
[    1.346505] pci 0000:11:02.0: PCI bridge to [bus 14]
[    1.346510] pci 0000:11:02.0:   bridge window [io  0xc000-0xcfff]
[    1.346519] pci 0000:11:02.0:   bridge window [mem 0xc4200000-0xc43ffff=
f]
[    1.346526] pci 0000:11:02.0:   bridge window [mem 0xd800200000-0xd8003=
fffff 64bit pref]
[    1.346538] pci 0000:11:03.0: PCI bridge to [bus 15]
[    1.346543] pci 0000:11:03.0:   bridge window [io  0xd000-0xdfff]
[    1.346552] pci 0000:11:03.0:   bridge window [mem 0xc4400000-0xc45ffff=
f]
[    1.346560] pci 0000:11:03.0:   bridge window [mem 0xd800400000-0xd8005=
fffff 64bit pref]
[    1.346572] pci 0000:11:04.0: PCI bridge to [bus 16]
[    1.346593] pci 0000:10:00.0: PCI bridge to [bus 11-16]
[    1.346598] pci 0000:10:00.0:   bridge window [io  0xb000-0xdfff]
[    1.346607] pci 0000:10:00.0:   bridge window [mem 0xc4000000-0xc45ffff=
f]
[    1.346614] pci 0000:10:00.0:   bridge window [mem 0xd800000000-0xd8005=
fffff 64bit pref]
[    1.346626] pci 0000:0f:00.0: PCI bridge to [bus 10-3f]
[    1.346630] pci 0000:0f:00.0:   bridge window [io  0xb000-0xdfff]
[    1.346636] pci 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[    1.346641] pci 0000:0f:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[    1.346649] pci 0000:0f:01.0: PCI bridge to [bus 40-6f]
[    1.346653] pci 0000:0f:01.0:   bridge window [io  0x8000-0xafff]
[    1.346659] pci 0000:0f:01.0:   bridge window [mem 0xac000000-0xc3fffff=
f]
[    1.346664] pci 0000:0f:01.0:   bridge window [mem 0xb800000000-0xd7fff=
fffff 64bit pref]
[    1.346672] pci 0000:0f:02.0: PCI bridge to [bus 70]
[    1.346678] pci 0000:0f:02.0:   bridge window [mem 0xdc400000-0xdc7ffff=
f]
[    1.346687] pci 0000:0f:03.0: PCI bridge to [bus 71]
[    1.346693] pci 0000:0f:03.0:   bridge window [mem 0xdc000000-0xdc3ffff=
f]
[    1.346702] pci 0000:0e:00.0: PCI bridge to [bus 0f-71]
[    1.346706] pci 0000:0e:00.0:   bridge window [io  0x8000-0xdfff]
[    1.346712] pci 0000:0e:00.0:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    1.346717] pci 0000:0e:00.0:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    1.346725] pci 0000:00:02.2: PCI bridge to [bus 0e-71]
[    1.346728] pci 0000:00:02.2:   bridge window [io  0x8000-0xdfff]
[    1.346733] pci 0000:00:02.2:   bridge window [mem 0xac000000-0xdc7ffff=
f]
[    1.346738] pci 0000:00:02.2:   bridge window [mem 0xb800000000-0xf7fff=
fffff 64bit pref]
[    1.346765] pci 0000:00:08.1: PCI bridge to [bus 72]
[    1.346768] pci 0000:00:08.1:   bridge window [io  0xe000-0xefff]
[    1.346774] pci 0000:00:08.1:   bridge window [mem 0xdd200000-0xdd7ffff=
f]
[    1.346778] pci 0000:00:08.1:   bridge window [mem 0xf800000000-0xf80ff=
fffff 64bit pref]
[    1.346785] pci 0000:00:08.2: PCI bridge to [bus 73]
[    1.346789] pci 0000:00:08.2:   bridge window [mem 0xdda00000-0xddaffff=
f]
[    1.346794] pci 0000:00:08.2:   bridge window [mem 0xf810000000-0xf8100=
fffff 64bit pref]
[    1.346800] pci 0000:00:08.3: PCI bridge to [bus 74]
[    1.346805] pci 0000:00:08.3:   bridge window [mem 0xdd800000-0xdd9ffff=
f]
[    1.346812] pci_bus 0000:00: resource 4 [io  0x0000-0x03af window]
[    1.346815] pci_bus 0000:00: resource 5 [io  0x03e0-0x0cf7 window]
[    1.346818] pci_bus 0000:00: resource 6 [io  0x03b0-0x03df window]
[    1.346822] pci_bus 0000:00: resource 7 [io  0x0d00-0xffff window]
[    1.346825] pci_bus 0000:00: resource 8 [mem 0x000a0000-0x000dffff wind=
ow]
[    1.346829] pci_bus 0000:00: resource 9 [mem 0xf2000000-0xf6ffffff wind=
ow]
[    1.346832] pci_bus 0000:00: resource 10 [mem 0xf0000000-0xf1ffffff win=
dow]
[    1.346836] pci_bus 0000:00: resource 11 [mem 0xa0000000-0xdfffffff win=
dow]
[    1.346839] pci_bus 0000:00: resource 12 [mem 0x1060000000-0xfcffffffff=
 window]
[    1.346843] pci_bus 0000:01: resource 1 [mem 0xddb00000-0xddbfffff]
[    1.346847] pci_bus 0000:02: resource 0 [io  0xf000-0xffff]
[    1.346850] pci_bus 0000:02: resource 1 [mem 0xdca00000-0xdd0fffff]
[    1.346853] pci_bus 0000:03: resource 0 [io  0xf000-0xffff]
[    1.346856] pci_bus 0000:03: resource 1 [mem 0xdca00000-0xdd0fffff]
[    1.346859] pci_bus 0000:05: resource 0 [io  0xf000-0xffff]
[    1.346863] pci_bus 0000:05: resource 1 [mem 0xdd000000-0xdd0fffff]
[    1.346866] pci_bus 0000:06: resource 1 [mem 0xdca00000-0xdccfffff]
[    1.346870] pci_bus 0000:0c: resource 1 [mem 0xdcf00000-0xdcffffff]
[    1.346873] pci_bus 0000:0d: resource 1 [mem 0xdce00000-0xdcefffff]
[    1.346876] pci_bus 0000:0e: resource 0 [io  0x8000-0xdfff]
[    1.346879] pci_bus 0000:0e: resource 1 [mem 0xac000000-0xdc7fffff]
[    1.346883] pci_bus 0000:0e: resource 2 [mem 0xb800000000-0xf7ffffffff =
64bit pref]
[    1.346886] pci_bus 0000:0f: resource 0 [io  0x8000-0xdfff]
[    1.346889] pci_bus 0000:0f: resource 1 [mem 0xac000000-0xdc7fffff]
[    1.346893] pci_bus 0000:0f: resource 2 [mem 0xb800000000-0xf7ffffffff =
64bit pref]
[    1.346896] pci_bus 0000:10: resource 0 [io  0xb000-0xdfff]
[    1.346899] pci_bus 0000:10: resource 1 [mem 0xc4000000-0xdbffffff]
[    1.346903] pci_bus 0000:10: resource 2 [mem 0xd800000000-0xf7ffffffff =
64bit pref]
[    1.346906] pci_bus 0000:11: resource 0 [io  0xb000-0xdfff]
[    1.346909] pci_bus 0000:11: resource 1 [mem 0xc4000000-0xc45fffff]
[    1.346913] pci_bus 0000:11: resource 2 [mem 0xd800000000-0xd8005fffff =
64bit pref]
[    1.346917] pci_bus 0000:13: resource 0 [io  0xb000-0xbfff]
[    1.346920] pci_bus 0000:13: resource 1 [mem 0xc4000000-0xc41fffff]
[    1.346923] pci_bus 0000:13: resource 2 [mem 0xd800000000-0xd8001fffff =
64bit pref]
[    1.346927] pci_bus 0000:14: resource 0 [io  0xc000-0xcfff]
[    1.346930] pci_bus 0000:14: resource 1 [mem 0xc4200000-0xc43fffff]
[    1.346933] pci_bus 0000:14: resource 2 [mem 0xd800200000-0xd8003fffff =
64bit pref]
[    1.346937] pci_bus 0000:15: resource 0 [io  0xd000-0xdfff]
[    1.346940] pci_bus 0000:15: resource 1 [mem 0xc4400000-0xc45fffff]
[    1.346943] pci_bus 0000:15: resource 2 [mem 0xd800400000-0xd8005fffff =
64bit pref]
[    1.346947] pci_bus 0000:40: resource 0 [io  0x8000-0xafff]
[    1.346950] pci_bus 0000:40: resource 1 [mem 0xac000000-0xc3ffffff]
[    1.346953] pci_bus 0000:40: resource 2 [mem 0xb800000000-0xd7ffffffff =
64bit pref]
[    1.346957] pci_bus 0000:70: resource 1 [mem 0xdc400000-0xdc7fffff]
[    1.346960] pci_bus 0000:71: resource 1 [mem 0xdc000000-0xdc3fffff]
[    1.346964] pci_bus 0000:72: resource 0 [io  0xe000-0xefff]
[    1.346967] pci_bus 0000:72: resource 1 [mem 0xdd200000-0xdd7fffff]
[    1.346970] pci_bus 0000:72: resource 2 [mem 0xf800000000-0xf80fffffff =
64bit pref]
[    1.346974] pci_bus 0000:73: resource 1 [mem 0xdda00000-0xddafffff]
[    1.346977] pci_bus 0000:73: resource 2 [mem 0xf810000000-0xf8100fffff =
64bit pref]
[    1.346981] pci_bus 0000:74: resource 1 [mem 0xdd800000-0xdd9fffff]
[    1.347179] pci 0000:00:00.0: enhanced atomics disabled
[    1.347612] pci 0000:72:00.1: D0 power state depends on 0000:72:00.0
[    1.348148] PCI: CLS 64 bytes, default 64
[    1.348179] NET: Registered PF_INET6 protocol family
[    1.348349] Segment Routing with IPv6
[    1.348358] In-situ OAM (IOAM) with IPv6
[    1.348419] pci 0000:00:00.2: AMD-Vi: IOMMU performance counters suppor=
ted
[    1.348521] pci 0000:00:01.0: Adding to iommu group 0
[    1.348553] pci 0000:00:01.2: Adding to iommu group 1
[    1.348632] pci 0000:00:02.0: Adding to iommu group 2
[    1.348664] pci 0000:00:02.1: Adding to iommu group 3
[    1.348692] pci 0000:00:02.2: Adding to iommu group 4
[    1.348732] pci 0000:00:03.0: Adding to iommu group 5
[    1.348771] pci 0000:00:04.0: Adding to iommu group 6
[    1.348860] pci 0000:00:08.0: Adding to iommu group 7
[    1.348891] pci 0000:00:08.1: Adding to iommu group 8
[    1.348920] pci 0000:00:08.2: Adding to iommu group 9
[    1.348951] pci 0000:00:08.3: Adding to iommu group 10
[    1.349006] pci 0000:00:14.0: Adding to iommu group 11
[    1.349032] pci 0000:00:14.3: Adding to iommu group 11
[    1.349173] pci 0000:00:18.0: Adding to iommu group 12
[    1.349199] pci 0000:00:18.1: Adding to iommu group 12
[    1.349225] pci 0000:00:18.2: Adding to iommu group 12
[    1.349253] pci 0000:00:18.3: Adding to iommu group 12
[    1.349280] pci 0000:00:18.4: Adding to iommu group 12
[    1.349306] pci 0000:00:18.5: Adding to iommu group 12
[    1.349333] pci 0000:00:18.6: Adding to iommu group 12
[    1.349359] pci 0000:00:18.7: Adding to iommu group 12
[    1.349392] pci 0000:01:00.0: Adding to iommu group 13
[    1.349427] pci 0000:02:00.0: Adding to iommu group 14
[    1.349461] pci 0000:03:00.0: Adding to iommu group 15
[    1.349496] pci 0000:03:02.0: Adding to iommu group 16
[    1.349530] pci 0000:03:03.0: Adding to iommu group 17
[    1.349565] pci 0000:03:04.0: Adding to iommu group 18
[    1.349599] pci 0000:03:05.0: Adding to iommu group 19
[    1.349636] pci 0000:03:06.0: Adding to iommu group 20
[    1.349669] pci 0000:03:07.0: Adding to iommu group 21
[    1.349703] pci 0000:03:08.0: Adding to iommu group 22
[    1.349738] pci 0000:03:0c.0: Adding to iommu group 23
[    1.349773] pci 0000:03:0d.0: Adding to iommu group 24
[    1.349781] pci 0000:05:00.0: Adding to iommu group 16
[    1.349790] pci 0000:06:00.0: Adding to iommu group 17
[    1.349798] pci 0000:0c:00.0: Adding to iommu group 23
[    1.349805] pci 0000:0d:00.0: Adding to iommu group 24
[    1.349836] pci 0000:0e:00.0: Adding to iommu group 25
[    1.349871] pci 0000:0f:00.0: Adding to iommu group 26
[    1.349908] pci 0000:0f:01.0: Adding to iommu group 27
[    1.349940] pci 0000:0f:02.0: Adding to iommu group 28
[    1.349974] pci 0000:0f:03.0: Adding to iommu group 29
[    1.349983] pci 0000:10:00.0: Adding to iommu group 26
[    1.350005] pci 0000:11:00.0: Adding to iommu group 26
[    1.350017] pci 0000:11:01.0: Adding to iommu group 26
[    1.350029] pci 0000:11:02.0: Adding to iommu group 26
[    1.350041] pci 0000:11:03.0: Adding to iommu group 26
[    1.350053] pci 0000:11:04.0: Adding to iommu group 26
[    1.350062] pci 0000:70:00.0: Adding to iommu group 28
[    1.350071] pci 0000:71:00.0: Adding to iommu group 29
[    1.350121] pci 0000:72:00.0: Adding to iommu group 30
[    1.350149] pci 0000:72:00.1: Adding to iommu group 31
[    1.350177] pci 0000:72:00.2: Adding to iommu group 32
[    1.350204] pci 0000:72:00.3: Adding to iommu group 33
[    1.350232] pci 0000:72:00.4: Adding to iommu group 34
[    1.350260] pci 0000:72:00.6: Adding to iommu group 35
[    1.350288] pci 0000:73:00.0: Adding to iommu group 36
[    1.350320] pci 0000:73:00.1: Adding to iommu group 37
[    1.350349] pci 0000:74:00.0: Adding to iommu group 38
[    1.350377] pci 0000:74:00.3: Adding to iommu group 39
[    1.350405] pci 0000:74:00.4: Adding to iommu group 40
[    1.353013] AMD-Vi: Extended features (0x246577efa2254afa, 0x0): PPR NX=
 GT [5] IA GA PC GA_vAPIC PerfOpt
[    1.353025] AMD-Vi: Interrupt remapping enabled
[    1.625153] AMD-Vi: Virtual APIC enabled
[    1.625211] PCI-DMA: Using software bounce buffering for IO (SWIOTLB)
[    1.625216] software IO TLB: mapped [mem 0x000000007b3eb000-0x000000007=
f3eb000] (64MB)
[    1.625265] ACPI: bus type thunderbolt registered
[    1.625475] thunderbolt 0000:71:00.0: enabling device (0000 -> 0002)
[    1.625555] thunderbolt 0000:71:00.0: IOMMU DMA protection is enabled
[    1.625562] thunderbolt 0000:71:00.0: total paths: 21
[    1.626512] thunderbolt 0000:71:00.0: allocating TX ring 0 of size 10
[    1.626591] thunderbolt 0000:71:00.0: allocating RX ring 0 of size 10
[    1.626669] thunderbolt 0000:71:00.0: control channel created
[    1.626671] thunderbolt 0000:71:00.0: using software connection manager
[    1.626804] thunderbolt 0000:71:00.0: created link from 0000:0f:00.0
[    1.626825] thunderbolt 0000:71:00.0: created link from 0000:0f:01.0
[    1.626895] thunderbolt 0000:71:00.0: NHI initialized, starting thunder=
bolt
[    1.626897] thunderbolt 0000:71:00.0: control channel starting...
[    1.626898] thunderbolt 0000:71:00.0: starting TX ring 0
[    1.626915] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[    1.626917] thunderbolt 0000:71:00.0: starting RX ring 0
[    1.626924] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[    1.626931] thunderbolt 0000:71:00.0: security level set to user
[    1.627106] thunderbolt 0000:71:00.0: current switch config:
[    1.627107] thunderbolt 0000:71:00.0:  USB4 Switch: 174c:2428 (Revision=
: 0, TB Version: 32)
[    1.627110] thunderbolt 0000:71:00.0:   Max Port Number: 11
[    1.627111] thunderbolt 0000:71:00.0:   Config:
[    1.627112] thunderbolt 0000:71:00.0:    Upstream Port Number: 5 Depth:=
 0 Route String: 0x0 Enabled: 1, PlugEventsDelay: 255ms
[    1.627114] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[    1.628937] thunderbolt 0000:71:00.0: initializing Switch at 0x0 (depth=
: 0, up port: 5)
[    1.631263] thunderbolt 0000:71:00.0: 0: credit allocation parameters:
[    1.631266] thunderbolt 0000:71:00.0: 0:  USB3: 64
[    1.631269] thunderbolt 0000:71:00.0: 0:  DP AUX: 2
[    1.631271] thunderbolt 0000:71:00.0: 0:  DP main: 0
[    1.631274] thunderbolt 0000:71:00.0: 0:  PCIe: 64
[    1.631276] thunderbolt 0000:71:00.0: 0:  DMA: 32
[    1.633552] thunderbolt 0000:71:00.0: 0: DROM version: 1
[    1.634240] thunderbolt 0000:71:00.0: 0: uid: 0x5a447f00174c872d
[    1.635004] thunderbolt 0000:71:00.0:  Port 1: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.635008] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.635011] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.635013] thunderbolt 0000:71:00.0:   NFC Credits: 0x4ae00000
[    1.635015] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.635702] thunderbolt 0000:71:00.0:  Port 2: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.635706] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.635708] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.635711] thunderbolt 0000:71:00.0:   NFC Credits: 0x8ae00000
[    1.635713] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.636475] thunderbolt 0000:71:00.0:  Port 3: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.636478] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.636481] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.636483] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[    1.636485] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.637172] thunderbolt 0000:71:00.0:  Port 4: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: Port (0x1))
[    1.637175] thunderbolt 0000:71:00.0:   Max hop id (in/out): 27/27
[    1.637178] thunderbolt 0000:71:00.0:   Max counters: 7
[    1.637180] thunderbolt 0000:71:00.0:   NFC Credits: 0xae00000
[    1.637182] thunderbolt 0000:71:00.0:   Credits (total/control): 174/2
[    1.637338] thunderbolt 0000:71:00.0:  Port 5: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: NHI (0x2))
[    1.637341] thunderbolt 0000:71:00.0:   Max hop id (in/out): 20/27
[    1.637343] thunderbolt 0000:71:00.0:   Max counters: 0
[    1.637346] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.637348] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.637503] thunderbolt 0000:71:00.0:  Port 6: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[    1.637507] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    1.637509] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.637511] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.637514] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.637669] thunderbolt 0000:71:00.0:  Port 7: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: PCIe (0x100101))
[    1.637672] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    1.637675] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.637677] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.637679] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.637835] thunderbolt 0000:71:00.0:  Port 8: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[    1.637838] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[    1.637840] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.637843] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.637845] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.638000] thunderbolt 0000:71:00.0:  Port 9: 0:0 (Revision: 0, TB Ver=
sion: 1, Type: USB (0x200101))
[    1.638004] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/27
[    1.638006] thunderbolt 0000:71:00.0:   Max counters: 1
[    1.638008] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.638011] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.638166] thunderbolt 0000:71:00.0:  Port 10: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[    1.638170] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[    1.638172] thunderbolt 0000:71:00.0:   Max counters: 0
[    1.638174] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.638176] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.638332] thunderbolt 0000:71:00.0:  Port 11: 0:0 (Revision: 0, TB Ve=
rsion: 1, Type: DP/HDMI (0xe0101))
[    1.638335] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/27
[    1.638338] thunderbolt 0000:71:00.0:   Max counters: 0
[    1.638340] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    1.638342] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    1.638345] thunderbolt 0000:71:00.0: 0: running quirk_stuck_pending
[    1.638351] thunderbolt 0000:71:00.0: 0:5: pending bit does not clear, =
reading it once
[    1.640257] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[    1.640335] thunderbolt 0000:71:00.0: 0: TMU: current mode: bi-directio=
nal, HiFi
[    1.641613] thunderbolt 0000:71:00.0: 0: NVM version 200011.240521
[    1.641753] thunderbolt 0000:71:00.0: 0: TMU: mode change bi-directiona=
l, HiFi -> uni-directional, LowRes requested
[    1.642088] thunderbolt 0000:71:00.0: 0: TMU: mode set to: uni-directio=
nal, LowRes
[    1.642328] thunderbolt 0000:71:00.0: 0: resetting
[    1.643277] thunderbolt 0000:71:00.0: acking hot unplug event on 0:1
[    1.675335] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[    1.675756] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[    1.675768] thunderbolt 0000:71:00.0: 0:1: got unplug event for disconn=
ected port, ignoring
[    1.676025] RAPL PMU: API unit is 2^-32 Joules, 2 fixed counters, 16384=
0 ms ovfl timer
[    1.676032] RAPL PMU: hw unit of domain package 2^-16 Joules
[    1.676038] RAPL PMU: hw unit of domain core 2^-16 Joules
[    1.676044] LVT offset 0 assigned for vector 0x400
[    1.676196] perf: AMD IBS detected (0x00000bff)
[    1.676316] amd_uncore: 4 amd_df counters detected
[    1.676335] amd_uncore: 6 amd_l3 counters detected
[    1.676347] amd_uncore: 4 amd_umc_0 counters detected
[    1.676359] amd_uncore: 4 amd_umc_1 counters detected
[    1.676370] amd_uncore: 4 amd_umc_2 counters detected
[    1.676379] amd_uncore: 4 amd_umc_3 counters detected
[    1.676491] perf/amd_iommu: Detected AMD IOMMU #0 (2 banks, 4 counters/=
bank).
[    1.676534] kvm_amd: TSC scaling supported
[    1.676539] kvm_amd: Nested Virtualization enabled
[    1.676544] kvm_amd: Nested Paging enabled
[    1.676549] kvm_amd: LBR virtualization supported
[    1.676556] kvm_amd: AVIC enabled
[    1.676559] kvm_amd: x2AVIC enabled (max 512 vCPUs)
[    1.676563] kvm_amd: Virtual GIF supported
[    1.676566] kvm_amd: Virtual NMI enabled
[    1.681132] mce: Machine check injector initialized
[    1.682841] Initialise system trusted keyrings
[    1.682880] workingset: timestamp_bits=3D46 (anon: 41) max_order=3D24 b=
ucket_order=3D0 (anon: 0)
[    1.682976] squashfs: version 4.0 (2009/01/31) Phillip Lougher
[    1.683012] Key type nfs_keyring registered
[    1.683071] NFS: Registering the id_resolver key type
[    1.683075] Key type id_resolver registered
[    1.683078] Key type id_legacy registered
[    1.683081] nfs4filelayout_init: NFSv4 File Layout Driver Registering..=
.
[    1.683085] nfs4flexfilelayout_init: NFSv4 Flexfile Layout Driver Regis=
tering...
[    1.683125] fuse: init (API version 7.47)
[    1.683239] SGI XFS with security attributes, no debug enabled
[    1.683472] cryptd: max_cpu_qlen set to 1000
[    1.688089] NET: Registered PF_ALG protocol family
[    1.688111] Key type asymmetric registered
[    1.688114] Asymmetric key parser 'x509' registered
[    1.688128] Block layer SCSI generic (bsg) driver version 0.4 loaded (m=
ajor 249)
[    1.688132] io scheduler mq-deadline registered
[    1.688135] io scheduler kyber registered
[    1.688153] io scheduler bfq registered
[    1.689842] pcieport 0000:00:01.2: PME: Signaling with IRQ 49
[    1.690113] pcieport 0000:00:02.1: PME: Signaling with IRQ 50
[    1.690370] pcieport 0000:00:02.2: PME: Signaling with IRQ 51
[    1.690634] pcieport 0000:00:08.1: PME: Signaling with IRQ 52
[    1.690944] pcieport 0000:00:08.2: PME: Signaling with IRQ 53
[    1.691194] pcieport 0000:00:08.3: PME: Signaling with IRQ 54
[    1.693810] pcieport 0000:0f:00.0: pciehp: Slot #0 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[    1.694303] pcieport 0000:0f:00.0: pciehp: Slot(0): Card not present
[    1.694315] pci_bus 0000:12: busn_res: [bus 12] is released
[    1.694621] pci_bus 0000:13: busn_res: [bus 13] is released
[    1.694697] pcieport 0000:0f:01.0: pciehp: Slot #0 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[    1.694900] pci_bus 0000:14: busn_res: [bus 14] is released
[    1.695174] pci_bus 0000:15: busn_res: [bus 15] is released
[    1.695407] pci_bus 0000:16: busn_res: [bus 16] is released
[    1.695611] pci_bus 0000:11: busn_res: [bus 11-16] is released
[    1.699236] input: Power Button as /devices/platform/PNP0C0C:00/input/i=
nput0
[    1.699265] ACPI: button: Power Button [PWRB]
[    1.699310] input: Power Button as /devices/platform/LNXPWRBN:00/input/=
input1
[    1.699354] ACPI: button: Power Button [PWRF]
[    1.699480] ACPI: video: Video Device [VGA] (multi-head: yes  rom: no  =
post: no)
[    1.699778] input: Video Bus as /devices/pci0000:00/0000:00:08.1/acpi.v=
ideo_bus.0/input/input2
[    1.699829] Monitor-Mwait will be used to enter C-1 state
[    1.703254] Estimated ratio of average max frequency by base frequency =
(times 1024): 1143
[    1.703854] Serial: 8250/16550 driver, 4 ports, IRQ sharing enabled
[    1.705163] Non-volatile memory driver v1.3
[    1.705526] ACPI: bus type drm_connector registered
[    1.705555] [drm:amdgpu_atif_pci_probe_handle.isra.0] Found ATIF handle=
 \_SB_.PCI0.GP17.VGA_.ATIF
[    1.705743] [drm:amdgpu_atif_verify_interface.constprop.0] ATIF version=
 1
[    1.705747] [drm:amdgpu_atcs_pci_probe_handle.isra.0] Found ATCS handle=
 \_SB_.PCI0.GP17.VGA_.ATCS
[    1.706554] [drm:amdgpu_atcs_verify_interface.constprop.0] ATCS version=
 1
[    1.706746] [drm:amdgpu_atif_get_notification_params.constprop.0] SYSTE=
M_PARAMS: mask =3D 0x1, flags =3D 0x3
[    1.706748] [drm:amdgpu_atif_get_notification_params.constprop.0] Notif=
ication enabled, command code =3D 0x81
[    1.719449] [drm:amdgpu_acpi_enumerate_xcc.isra.0] No matching acpi dev=
ice found for AMD3000
[    1.719525] amdgpu: Virtual CRAT table created for CPU
[    1.719546] amdgpu: Topology: Add CPU node
[    1.719741] stackdepot: allocating hash table of 1048576 entries via kv=
calloc
[    1.721763] stackdepot: allocating space for 8192 stack pools via kvcal=
loc
[    1.721797] amdgpu 0000:72:00.0: enabling device (0006 -> 0007)
[    1.721878] amdgpu 0000:72:00.0: initializing kernel modesetting (IP DI=
SCOVERY 0x1002:0x15BF 0x1458:0xD000 0x06).
[    1.721902] amdgpu 0000:72:00.0: register mmio base: 0xDD700000
[    1.721906] amdgpu 0000:72:00.0: register mmio size: 524288
[    1.722033] amdgpu 0000:72:00.0: [drm:amdgpu_discovery_init] use ip dis=
covery information from memory
[    1.725498] amdgpu 0000:72:00.0: detected ip block number 0 <common_v1_=
0_0> (soc21_common)
[    1.725503] amdgpu 0000:72:00.0: detected ip block number 1 <gmc_v11_0_=
0> (gmc_v11_0)
[    1.725507] amdgpu 0000:72:00.0: detected ip block number 2 <ih_v6_0_0>=
 (ih_v6_0)
[    1.725511] amdgpu 0000:72:00.0: detected ip block number 3 <psp_v13_0_=
4> (psp)
[    1.725515] amdgpu 0000:72:00.0: detected ip block number 4 <smu_v13_0_=
0> (smu)
[    1.725519] amdgpu 0000:72:00.0: detected ip block number 5 <dce_v1_0_0=
> (dm)
[    1.725523] amdgpu 0000:72:00.0: detected ip block number 6 <gfx_v11_0_=
0> (gfx_v11_0)
[    1.725527] amdgpu 0000:72:00.0: detected ip block number 7 <sdma_v6_0_=
0> (sdma_v6_0)
[    1.725531] amdgpu 0000:72:00.0: detected ip block number 8 <vcn_v4_0_0=
> (vcn_v4_0)
[    1.725535] amdgpu 0000:72:00.0: detected ip block number 9 <jpeg_v4_0_=
0> (jpeg_v4_0)
[    1.725539] amdgpu 0000:72:00.0: detected ip block number 10 <mes_v11_0=
_0> (mes_v11_0)
[    1.725561] amdgpu 0000:72:00.0: Fetched VBIOS from VFCT
[    1.725566] amdgpu 0000:72:00.0: [drm] ATOM BIOS: 113-PHXGENERIC-001, b=
uild: 00132130, ver: 022.012.000.028.000001, 2024/12/10
[    1.726653] amdgpu 0000:72:00.0: vgaarb: deactivate vga console
[    1.726658] amdgpu 0000:72:00.0: Trusted Memory Zone (TMZ) feature enab=
led
[    1.726693] amdgpu 0000:72:00.0: vm size is 262144 GB, 4 levels, block =
size is 9-bit, fragment size is 9-bit
[    1.726717] amdgpu 0000:72:00.0: VRAM: 2048M 0x0000008000000000 - 0x000=
000807FFFFFFF (2048M used)
[    1.726722] amdgpu 0000:72:00.0: GART: 512M 0x00007FFF00000000 - 0x0000=
7FFF1FFFFFFF
[    1.726735] amdgpu 0000:72:00.0: [drm] Detected VRAM RAM=3D2048M, BAR=
=3D2048M
[    1.726738] amdgpu 0000:72:00.0: [drm] RAM width 64bits DDR5
[    1.726972] amdgpu 0000:72:00.0:  2048M of VRAM memory ready
[    1.726976] amdgpu 0000:72:00.0:  30929M of GTT memory ready.
[    1.727020] amdgpu 0000:72:00.0: [drm] GART: num cpu pages 131072, num =
gpu pages 131072
[    1.727514] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[    1.728015] amdgpu 0000:72:00.0: [drm] Loading DMUB firmware via PSP: v=
ersion=3D0x08006500
[    1.728434] amdgpu 0000:72:00.0: [VCN instance 0] Found VCN firmware Ve=
rsion ENC: 1.24 DEC: 9 VEP: 0 Revision: 55
[    1.728563] amdgpu 0000:72:00.0: MES: vmid_uq_mask_mmhub 0x0000ff00, vm=
id_uq_mask_gfxhub 0x0000ff00
[    1.728568] amdgpu 0000:72:00.0: MES: gfx_hqd_mask 0x00000002, compute_=
hqd_mask 0x0000000c, sdma_hqd_mask 0x000000fc
[    1.753822] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[    2.426567] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[    2.434705] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[    2.434713] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[    2.434776] amdgpu 0000:72:00.0: smu driver if version =3D 0x00000008, =
smu fw if version =3D 0x00000008, smu fw program =3D 0, smu fw version =3D=
 0x004c7500 (76.117.0)
[    2.461415] amdgpu 0000:72:00.0: SMU is initialized successfully!
[    2.461419] [drm:amdgpu_dm_irq_init] DM_IRQ
[    2.461439] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] Seamless boot req=
uested
[    2.461595] [drm:dal_firmware_parser_init_cmd_tbl] Don't enable_disp_po=
wer_gating enable_crtc for v0
[    2.462327] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 number of connectors: 5
[    2.462332] [drm:create_links] DC: create_links: connectors_num: physic=
al:5, virtual:1
[    2.462335] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 0, link_index: 0
[    2.462338] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 12
[    2.462344] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.462348] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 0
[    2.462351] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.462376] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.462378] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 0
[    2.462382] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.462384] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 0
[    2.462386] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.462388] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[0] descr=
iption: signal: HDMI: TYPE A
[    2.462392] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.462394] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.462396] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 3
[    2.462399] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.462401] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 0
[    2.462411] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.462413] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 2, link_index: 1
[    2.462416] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 12
[    2.462419] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.462423] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 2
[    2.462425] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.462433] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.462435] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 2
[    2.462438] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.462440] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 0
[    2.462442] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.462444] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[2] descr=
iption: signal: HDMI: TYPE A
[    2.462447] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.462449] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.462451] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 4
[    2.462453] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.462456] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 0
[    2.462468] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.462470] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 3, link_index: 2
[    2.462472] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 19
[    2.462475] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.462478] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 3
[    2.462480] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.462488] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.462490] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 3
[    2.462493] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.462495] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 1
[    2.462497] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.462499] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[3] descr=
iption: signal: Display Port
[    2.462502] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.462504] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.462506] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 1
[    2.462509] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.462511] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 2
[    2.462522] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.462525] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 printing link object info for connector number: 4, link_index: 3
[    2.462527] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- link_id: 19
[    2.462530] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- is_internal_display: 0
[    2.462532] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_line: 4
[    2.462535] amdgpu 0000:72:00.0: [drm:link_create_ddc_service] BIOS obj=
ect table - i2c_engine_id: 1
[    2.462542] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio id: 3
[    2.462544] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- hpd_gpio en: 4
[    2.462547] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- DP_IS_USB_C: 0
[    2.462549] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_DP2_CAPABLE: 1
[    2.462552] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- IS_HDMI_FRL_CAPABLE: 0
[    2.462554] amdgpu 0000:72:00.0: [drm:construct_phy] Connector[4] descr=
iption: signal: Display Port
[    2.462556] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.acpi_device: 0
[    2.462558] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.device_type: 3
[    2.462561] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- device_tag.dev_id.enum_id: 2
[    2.462563] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- ddi_channel_mapping: 0x00E4
[    2.462565] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- chip_caps: 2
[    2.462577] amdgpu 0000:72:00.0: [drm:construct_phy] BIOS object table =
- construct_phy finished successfully.
[    2.462579] amdgpu 0000:72:00.0: [drm:create_links] BIOS object table -=
 end
[    2.462582] amdgpu 0000:72:00.0: [drm:link_create] Connector[0] descrip=
tion:signal 32
[    2.462585] amdgpu 0000:72:00.0: [drm:link_create] Connector[1] descrip=
tion:signal 32
[    2.462589] amdgpu 0000:72:00.0: [drm:link_create] Connector[2] descrip=
tion:signal 32
[    2.462592] amdgpu 0000:72:00.0: [drm:link_create] Connector[3] descrip=
tion:signal 32
[    2.462656] amdgpu 0000:72:00.0: [drm:dc_create] Display Core initializ=
ed
[    2.462659] amdgpu 0000:72:00.0: [drm] Display Core v3.2.401 initialize=
d on DCN 3.1.4
[    2.462664] amdgpu 0000:72:00.0: [drm] DP-HDMI FRL PCON supported
[    2.465131] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[    2.466035] amdgpu 0000:72:00.0: [drm:dc_disable_dangling_timing_genera=
tors] dc_disable_dangling_timing_generators: powering down dangling hw blo=
cks to allow idle
[    2.466039] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[    2.466045] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[    2.466051] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[    2.466056] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    2.482739] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 6ms in optc314_disable_crtc line:141
[    2.507952] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] freesync_module i=
nit done 00000000c81395d0.
[    2.508063] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] hdcp_workqueue in=
it done 0000000040f927ae.
[    2.508211] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] dc_enable_dmub_ou=
tbox: dmub outbox notifications enabled
[    2.508800] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000ff733b80 for: dal_src=3D96, irq context=3D0
[    2.508932] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.508944] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.508948] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[    2.508953] amdgpu 0000:72:00.0: [drm] HDMI-A-1: PSR support 0, DC PSR =
ver -1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.508993] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.508997] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.509001] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[    2.509004] amdgpu 0000:72:00.0: [drm] HDMI-A-2: PSR support 0, DC PSR =
ver -1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.509051] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.509055] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.509058] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[    2.509061] amdgpu 0000:72:00.0: [drm] DP-1: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.509108] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.509112] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.509116] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: dc_sink didn't change.
[    2.509118] amdgpu 0000:72:00.0: [drm] DP-2: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.509179] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.509193] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.509196] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.509199] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.509203] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[    2.509206] amdgpu 0000:72:00.0: [drm] DP-3: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.509262] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.509275] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.509278] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.509282] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.509285] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[    2.509287] amdgpu 0000:72:00.0: [drm] DP-4: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.509346] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.509359] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.509362] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.509366] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.509369] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[    2.509372] amdgpu 0000:72:00.0: [drm] DP-5: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.509446] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.509459] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[    2.509462] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[    2.509466] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[    2.509469] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[    2.509472] amdgpu 0000:72:00.0: [drm] DP-6: PSR support 0, DC PSR ver =
-1, sink PSR ver 0 DPCD caps 0x0 su_y_granularity 0
[    2.509485] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.509490] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.509493] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.509496] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.509499] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.509502] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.509505] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.509508] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.509511] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[    2.509515] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 0000000083a3fb06 for: dal_src=3D84, irq context=3D1
[    2.509518] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000008d94f5ba for: dal_src=3D85, irq context=3D1
[    2.509521] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 0000000042e52c38 for: dal_src=3D86, irq context=3D1
[    2.509523] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000d4e2c524 for: dal_src=3D87, irq context=3D1
[    2.509526] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000008965c084 for: dal_src=3D72, irq context=3D1
[    2.509528] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000a78670cc for: dal_src=3D73, irq context=3D1
[    2.509531] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 0000000066956435 for: dal_src=3D74, irq context=3D1
[    2.509534] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 0000000049f87a89 for: dal_src=3D75, irq context=3D1
[    2.509536] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000003adae891 for: dal_src=3D1, irq context=3D0
[    2.509539] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000bc2e630c for: dal_src=3D3, irq context=3D0
[    2.509541] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000000faf8ce2 for: dal_src=3D4, irq context=3D0
[    2.509544] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000c9307180 for: dal_src=3D10, irq context=3D0
[    2.509547] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 000000004945270a for: dal_src=3D5, irq context=3D0
[    2.509549] [drm:amdgpu_dm_irq_register_interrupt] DM_IRQ: added irq ha=
ndler: 00000000b969557b for: dal_src=3D11, irq context=3D0
[    2.509552] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] amdgpu: No eDP de=
tected, skip initializing power module
[    2.509723] amdgpu 0000:72:00.0: [drm:amdgpu_dm_init] KMS initialized.
[    2.518923] kfd kfd: Allocated 3969056 bytes on gart
[    2.518941] kfd kfd: Total number of KFD nodes to be created: 1
[    2.519046] amdgpu: Virtual CRAT table created for GPU
[    2.519381] amdgpu: Topology: Add GPU node [0x1002:0x15bf]
[    2.519385] kfd kfd: added device 1002:15bf
[    2.519398] amdgpu 0000:72:00.0: SE 1, SH per SE 2, CU per SH 6, active=
_cu_number 12
[    2.519405] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[    2.519409] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[    2.519413] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[    2.519416] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[    2.519420] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[    2.519423] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[    2.519427] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[    2.519430] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[    2.519434] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[    2.519437] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[    2.519441] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[    2.519444] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[    2.519447] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[    2.519451] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[    2.520088] amdgpu 0000:72:00.0: [drm:amdgpu_device_init] Failed to par=
se UMA carveout info from VBIOS: -19
[    2.520212] amdgpu 0000:72:00.0: Runtime PM not available
[    2.520474] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:431:HDMI-A-1] adding connector to sysfs
[    2.520511] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:431:HDMI-A-1] generating connector hotplug event
[    2.520517] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:441:HDMI-A-2] adding connector to sysfs
[    2.520552] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:441:HDMI-A-2] generating connector hotplug event
[    2.520560] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:448:DP-1] adding connector to sysfs
[    2.520694] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:448:DP-1] generating connector hotplug event
[    2.520699] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:456:DP-2] adding connector to sysfs
[    2.520805] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:456:DP-2] generating connector hotplug event
[    2.520811] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:463:DP-3] adding connector to sysfs
[    2.520902] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:463:DP-3] generating connector hotplug event
[    2.520907] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:470:DP-4] adding connector to sysfs
[    2.520998] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:470:DP-4] generating connector hotplug event
[    2.521003] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:477:DP-5] adding connector to sysfs
[    2.521095] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:477:DP-5] generating connector hotplug event
[    2.521100] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:484:DP-6] adding connector to sysfs
[    2.521192] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:484:DP-6] generating connector hotplug event
[    2.521198] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_add] [CONNECT=
OR:491:Writeback-1] adding connector to sysfs
[    2.521221] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:491:Writeback-1] generating connector hotplug event
[    2.521226] amdgpu 0000:72:00.0: [drm] Registered 4 planes with drm pan=
ic
[    2.521242] [drm] Initialized amdgpu 3.65.0 for 0000:72:00.0 on minor 0
[    2.523406] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[    2.523416] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[    2.523422] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] status updated from unknown to disconnect=
ed
[    2.523427] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[    2.523433] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[    2.523437] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] status updated from unknown to disconnect=
ed
[    2.523441] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[    2.523453] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[    2.523458] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] status updated from unknown to disconnected
[    2.523464] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[    2.523468] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[    2.523473] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from unknown to disconnected
[    2.523477] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] disconnected
[    2.523481] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[    2.523493] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] status updated from unknown to disconnected
[    2.523497] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[    2.523506] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[    2.523516] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] status updated from unknown to disconnected
[    2.523520] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[    2.523524] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[    2.523529] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] status updated from unknown to disconnected
[    2.523533] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[    2.523538] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[    2.523542] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] status updated from unknown to disconnected
[    2.523546] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[    2.523550] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] No conn=
ectors reported connected with modes
[    2.523555] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[    2.523560] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[    2.523564] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[    2.523569] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? no
[    2.523583] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[    2.523588] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[    2.523597] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[    2.523602] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[    2.523608] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[    2.523614] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 16384x16384 config
[    2.523622] amdgpu 0000:72:00.0: [drm:__drm_fb_helper_initial_config_an=
d_unlock] test CRTC 0 primary plane
[    2.523630] amdgpu 0000:72:00.0: [drm] Cannot find any crtc or sizes
[    2.523662] [drm] pre_validate_dsc:1825 MST_DSC dsc precompute is not n=
eeded
[    2.523674] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.523679] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.523683] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.523686] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.523690] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.523694] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.523698] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.523701] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.523705] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.523709] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    2.528108] brd: module loaded
[    2.529893] loop: module loaded
[    2.530092] Loading iSCSI transport class v2.0-870.
[    2.530218] st: Version 20160209, fixed bufsize 32768, s/g segs 256
[    2.530249] SCSI Media Changer driver v0.25=20
[    2.530267] Key type psk registered
[    2.530795] nvme 0000:01:00.0: platform quirk: setting simple suspend
[    2.530916] nvme nvme0: pci function 0000:01:00.0
[    2.531089] ahci 0000:0d:00.0: SSS flag set, parallel bus scan disabled
[    2.531138] ahci 0000:0d:00.0: AHCI vers 0001.0301, 32 command slots, 6=
 Gbps, SATA mode
[    2.531143] ahci 0000:0d:00.0: 4/6 ports implemented (port mask 0xf)
[    2.531147] ahci 0000:0d:00.0: flags: 64bit ncq sntf stag pm led clo on=
ly pmp pio slum part sxs deso sadm sds apst=20
[    2.531947] scsi host0: ahci
[    2.532129] scsi host1: ahci
[    2.532282] scsi host2: ahci
[    2.532418] scsi host3: ahci
[    2.532546] scsi host4: ahci
[    2.532684] scsi host5: ahci
[    2.532756] ata1: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce801=
00 irq 68 lpm-pol 1 ext
[    2.532762] ata2: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce801=
80 irq 68 lpm-pol 1 ext
[    2.532767] ata3: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce802=
00 irq 68 lpm-pol 1 ext
[    2.532772] ata4: SATA max UDMA/133 abar m1024@0xdce80000 port 0xdce802=
80 irq 68 lpm-pol 1 ext
[    2.532776] ata5: DUMMY
[    2.532778] ata6: DUMMY
[    2.546508] nvme nvme0: D3 entry latency set to 10 seconds
[    2.547512] nvme nvme0: passthrough uses implicit buffer lengths
[    2.552714] nvme nvme0: 16/0/0 default/read/poll queues
[    2.552960] r8169 0000:05:00.0 eth0: RTL8125D, 10:ff:e0:67:3d:cd, XID 6=
88, IRQ 86 (1 total)
[    2.552967] r8169 0000:05:00.0 eth0: jumbo features [frames: 16362 byte=
s, tx checksumming: ko]
[    2.553094] xhci_hcd 0000:0c:00.0: xHCI Host Controller
[    2.553102] xhci_hcd 0000:0c:00.0: new USB bus registered, assigned bus=
 number 1
[    2.556035]  nvme0n1: p1 p2
[    2.609205] xhci_hcd 0000:0c:00.0: hcc params 0x0200ef81 hci version 0x=
110 quirks 0x0000000000000010
[    2.609921] xhci_hcd 0000:0c:00.0: xHCI Host Controller
[    2.609926] xhci_hcd 0000:0c:00.0: new USB bus registered, assigned bus=
 number 2
[    2.609931] xhci_hcd 0000:0c:00.0: Host supports USB 3.2 Enhanced Super=
Speed
[    2.610133] usb usb1: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.610165] usb usb1: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.610169] usb usb1: Product: xHCI Host Controller
[    2.610172] usb usb1: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.610176] usb usb1: SerialNumber: 0000:0c:00.0
[    2.610373] hub 1-0:1.0: USB hub found
[    2.610402] hub 1-0:1.0: 12 ports detected
[    2.622540] usb usb2: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.622545] usb usb2: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.622575] usb usb2: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.622579] usb usb2: Product: xHCI Host Controller
[    2.622582] usb usb2: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.622585] usb usb2: SerialNumber: 0000:0c:00.0
[    2.622758] hub 2-0:1.0: USB hub found
[    2.622777] hub 2-0:1.0: 5 ports detected
[    2.627988] xhci_hcd 0000:70:00.0: xHCI Host Controller
[    2.627994] xhci_hcd 0000:70:00.0: new USB bus registered, assigned bus=
 number 3
[    2.630672] xhci_hcd 0000:70:00.0: hcc params 0x0200ef81 hci version 0x=
120 quirks 0x0000000200000010
[    2.631916] xhci_hcd 0000:70:00.0: xHCI Host Controller
[    2.631924] xhci_hcd 0000:70:00.0: new USB bus registered, assigned bus=
 number 4
[    2.631929] xhci_hcd 0000:70:00.0: Host supports USB 3.2 Enhanced Super=
Speed
[    2.631957] usb usb3: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.631989] usb usb3: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.631993] usb usb3: Product: xHCI Host Controller
[    2.631996] usb usb3: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.632000] usb usb3: SerialNumber: 0000:70:00.0
[    2.632150] hub 3-0:1.0: USB hub found
[    2.632169] hub 3-0:1.0: 2 ports detected
[    2.634555] usb usb4: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.634560] usb usb4: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.634592] usb usb4: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.634595] usb usb4: Product: xHCI Host Controller
[    2.634598] usb usb4: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.634602] usb usb4: SerialNumber: 0000:70:00.0
[    2.634740] hub 4-0:1.0: USB hub found
[    2.634750] hub 4-0:1.0: 2 ports detected
[    2.637325] xhci_hcd 0000:72:00.3: xHCI Host Controller
[    2.637331] xhci_hcd 0000:72:00.3: new USB bus registered, assigned bus=
 number 5
[    2.637711] xhci_hcd 0000:72:00.3: hcc params 0x0128ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.638233] xhci_hcd 0000:72:00.3: xHCI Host Controller
[    2.638238] xhci_hcd 0000:72:00.3: new USB bus registered, assigned bus=
 number 6
[    2.638243] xhci_hcd 0000:72:00.3: Host supports USB 3.1 Enhanced Super=
Speed
[    2.638259] usb usb5: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.638290] usb usb5: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.638294] usb usb5: Product: xHCI Host Controller
[    2.638297] usb usb5: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.638300] usb usb5: SerialNumber: 0000:72:00.3
[    2.638454] hub 5-0:1.0: USB hub found
[    2.638472] hub 5-0:1.0: 2 ports detected
[    2.640604] usb usb6: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.640609] usb usb6: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.640639] usb usb6: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.640642] usb usb6: Product: xHCI Host Controller
[    2.640645] usb usb6: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.640648] usb usb6: SerialNumber: 0000:72:00.3
[    2.640799] hub 6-0:1.0: USB hub found
[    2.640817] hub 6-0:1.0: 2 ports detected
[    2.643286] xhci_hcd 0000:72:00.4: xHCI Host Controller
[    2.643293] xhci_hcd 0000:72:00.4: new USB bus registered, assigned bus=
 number 7
[    2.643638] xhci_hcd 0000:72:00.4: USB0 root hub has no ports
[    2.643649] xhci_hcd 0000:72:00.4: hcc params 0x0110ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.643869] usb usb7: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.643899] usb usb7: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.643903] usb usb7: Product: xHCI Host Controller
[    2.643906] usb usb7: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.643909] usb usb7: SerialNumber: 0000:72:00.4
[    2.644056] hub 7-0:1.0: USB hub found
[    2.644073] hub 7-0:1.0: 1 port detected
[    2.645817] xhci_hcd 0000:74:00.3: xHCI Host Controller
[    2.645823] xhci_hcd 0000:74:00.3: new USB bus registered, assigned bus=
 number 8
[    2.646182] xhci_hcd 0000:74:00.3: hcc params 0x0110ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.646789] xhci_hcd 0000:74:00.3: xHCI Host Controller
[    2.646794] xhci_hcd 0000:74:00.3: new USB bus registered, assigned bus=
 number 9
[    2.646799] xhci_hcd 0000:74:00.3: Host supports USB 3.1 Enhanced Super=
Speed
[    2.646815] usb usb8: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.646846] usb usb8: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.646850] usb usb8: Product: xHCI Host Controller
[    2.646853] usb usb8: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.646856] usb usb8: SerialNumber: 0000:74:00.3
[    2.646998] hub 8-0:1.0: USB hub found
[    2.647016] hub 8-0:1.0: 1 port detected
[    2.648155] usb usb9: We don't know the algorithms for LPM for this hos=
t, disabling LPM.
[    2.648159] usb usb9: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.648190] usb usb9: New USB device strings: Mfr=3D3, Product=3D2, Ser=
ialNumber=3D1
[    2.648194] usb usb9: Product: xHCI Host Controller
[    2.648197] usb usb9: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.648200] usb usb9: SerialNumber: 0000:74:00.3
[    2.648340] hub 9-0:1.0: USB hub found
[    2.648362] hub 9-0:1.0: 1 port detected
[    2.649832] xhci_hcd 0000:74:00.4: xHCI Host Controller
[    2.649838] xhci_hcd 0000:74:00.4: new USB bus registered, assigned bus=
 number 10
[    2.650199] xhci_hcd 0000:74:00.4: hcc params 0x0110ffc5 hci version 0x=
120 quirks 0x0000000200000010
[    2.650749] xhci_hcd 0000:74:00.4: xHCI Host Controller
[    2.650754] xhci_hcd 0000:74:00.4: new USB bus registered, assigned bus=
 number 11
[    2.650759] xhci_hcd 0000:74:00.4: Host supports USB 3.1 Enhanced Super=
Speed
[    2.650775] usb usb10: New USB device found: idVendor=3D1d6b, idProduct=
=3D0002, bcdDevice=3D7.04
[    2.650806] usb usb10: New USB device strings: Mfr=3D3, Product=3D2, Se=
rialNumber=3D1
[    2.650810] usb usb10: Product: xHCI Host Controller
[    2.650813] usb usb10: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.650817] usb usb10: SerialNumber: 0000:74:00.4
[    2.650925] hub 10-0:1.0: USB hub found
[    2.650938] hub 10-0:1.0: 1 port detected
[    2.652090] usb usb11: We don't know the algorithms for LPM for this ho=
st, disabling LPM.
[    2.652095] usb usb11: New USB device found: idVendor=3D1d6b, idProduct=
=3D0003, bcdDevice=3D7.04
[    2.652125] usb usb11: New USB device strings: Mfr=3D3, Product=3D2, Se=
rialNumber=3D1
[    2.652129] usb usb11: Product: xHCI Host Controller
[    2.652132] usb usb11: Manufacturer: Linux 7.4.0-rc5-x86_64 xhci-hcd
[    2.652135] usb usb11: SerialNumber: 0000:74:00.4
[    2.652247] hub 11-0:1.0: USB hub found
[    2.652264] hub 11-0:1.0: 1 port detected
[    2.653771] usbcore: registered new interface driver usb-storage
[    2.653844] i8042: PNP: No PS/2 controller found.
[    2.653905] mousedev: PS/2 mouse device common for all mice
[    2.654319] rtc_cmos PNP0B00:00: RTC can wake from S4
[    2.654713] rtc_cmos PNP0B00:00: registered as rtc0
[    2.654760] rtc_cmos PNP0B00:00: setting system clock to 2026-12-01T19:=
38:15 UTC (1796153895)
[    2.654821] rtc_cmos PNP0B00:00: alarms up to one month, y3k, 114 bytes=
 nvram
[    2.654856] i2c_dev: i2c /dev entries driver
[    2.655496] ir_imon_decoder: IR iMON protocol handler initialized
[    2.655499] IR JVC protocol handler initialized
[    2.655502] IR MCE Keyboard/mouse protocol handler initialized
[    2.655504] IR NEC protocol handler initialized
[    2.655507] IR RC5(x/sz) protocol handler initialized
[    2.655509] IR RC6 protocol handler initialized
[    2.655511] IR RCMM protocol handler initialized
[    2.655514] IR SANYO protocol handler initialized
[    2.655516] IR Sharp protocol handler initialized
[    2.655518] IR Sony protocol handler initialized
[    2.655520] IR XMP protocol handler initialized
[    2.655529] device-mapper: uevent: version 1.0.3
[    2.655571] device-mapper: ioctl: 4.50.0-ioctl (2025-04-28) initialised=
: dm-devel@lists.linux.dev
[    2.657514] ccp 0000:72:00.2: enabling device (0000 -> 0002)
[    2.658954] ccp 0000:72:00.2: tee enabled
[    2.659321] ccp 0000:72:00.2: psp enabled
[    2.659353] ccp_crypto: Cannot load: there are no available CCPs
[    2.659367] hid: raw HID events driver (C) Jiri Kosina
[    2.659485] usbcore: registered new interface driver usbhid
[    2.659489] usbhid: USB HID core driver
[    2.659665] usbcore: registered new interface driver snd-usb-audio
[    2.660787] IPVS: Registered protocols ()
[    2.660793] IPVS: Connection hash table configured (size=3D4096, memory=
=3D32Kbytes)
[    2.660829] IPVS: ipvs loaded.
[    2.660973] NET: Registered PF_PACKET protocol family
[    2.660989] 8021q: 802.1Q VLAN Support v1.8
[    2.661005] Key type dns_resolver registered
[    2.663630] x86/amd: Previous system reset reason [0x00080800]: softwar=
e wrote 0x6 to reset control register 0xCF9
[    2.663648] AGESA: AGESA!V9 ComboAm5PI 1.3.0.1e
[    2.663664] microcode: Current revision: 0x0a70520a
[    2.663949] IPI shorthand broadcast: enabled
[    2.677686] sched_clock: Marking stable (2670001628, 716030)->(26807314=
24, -10013766)
[    2.678315] registered taskstats version 1
[    2.678420] Loading compiled-in X.509 certificates
[    2.682422] cfg80211: Loading compiled-in X.509 certificates for regula=
tory database
[    2.684555] Loaded X.509 cert 'sforshee: 00b28ddf47aef9cea7'
[    2.684700] Loaded X.509 cert 'wens: 61c038651aabdcf94bd0ac7ff06c7248db=
18c600'
[    2.731126] tsc: Refined TSC clocksource calibration: 4199.979 MHz
[    2.731151] clocksource: tsc: mask: 0xffffffffffffffff max_cycles: 0x3c=
8a4da3a59, max_idle_ns: 440795302655 ns
[    2.731311] clocksource: Switched to clocksource tsc
[    2.852740] ata1: SATA link down (SStatus 0 SControl 300)
[    2.901052] usb 5-2: new high-speed USB device number 2 using xhci_hcd
[    2.901052] usb 1-6: new full-speed USB device number 2 using xhci_hcd
[    2.911158] usb 7-1: new high-speed USB device number 2 using xhci_hcd
[    3.056731] usb 5-2: New USB device found: idVendor=3D0bda, idProduct=
=3D5411, bcdDevice=3D1.16
[    3.062390] usb 7-1: New USB device found: idVendor=3D05e3, idProduct=
=3D0608, bcdDevice=3D60.70
[    3.065066] usb 5-2: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    3.065079] usb 5-2: Product: USB2.1 Hub
[    3.065084] usb 5-2: Manufacturer: Generic
[    3.065939] usb 7-1: New USB device strings: Mfr=3D0, Product=3D1, Seri=
alNumber=3D0
[    3.065945] usb 7-1: Product: USB2.0 Hub
[    3.120249] hub 5-2:1.0: USB hub found
[    3.121544] hub 5-2:1.0: 4 ports detected
[    3.125553] hub 7-1:1.0: USB hub found
[    3.126042] hub 7-1:1.0: 4 ports detected
[    3.182929] usb 6-2: new SuperSpeed USB device number 2 using xhci_hcd
[    3.208759] usb 6-2: New USB device found: idVendor=3D0bda, idProduct=
=3D0411, bcdDevice=3D1.16
[    3.215960] usb 6-2: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    3.215973] usb 6-2: Product: USB3.2 Hub
[    3.215978] usb 6-2: Manufacturer: Generic
[    3.248899] hub 6-2:1.0: USB hub found
[    3.250480] hub 6-2:1.0: 4 ports detected
[    3.340898] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[    3.343526] usb 1-6: New USB device found: idVendor=3D048d, idProduct=
=3D5711, bcdDevice=3D0.03
[    3.347380] ata2.00: ATA-8: ST2000LM003 HN-M201RAD, 2BC10001, max UDMA/=
133
[    3.347840] ata2.00: 3907029168 sectors, multi 16: LBA48 NCQ (depth 32)=
, AA
[    3.347850] ata2.00: Features: DIPM
[    3.354467] ata2.00: configured for UDMA/133
[    3.364782] scsi 1:0:0:0: Direct-Access     ATA      ST2000LM003 HN-M 0=
001 PQ: 0 ANSI: 5
[    3.365291] sd 1:0:0:0: [sda] 3907029168 512-byte logical blocks: (2.00=
 TB/1.82 TiB)
[    3.365301] sd 1:0:0:0: [sda] 4096-byte physical blocks
[    3.365317] sd 1:0:0:0: [sda] Write Protect is off
[    3.365323] sd 1:0:0:0: [sda] Mode Sense: 00 3a 00 00
[    3.365350] sd 1:0:0:0: [sda] Write cache: enabled, read cache: enabled=
, doesn't support DPO or FUA
[    3.365393] sd 1:0:0:0: [sda] Preferred minimum I/O size 4096 bytes
[    3.403680] usb 1-6: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    3.403693] usb 1-6: Product: GIGABYTE Device=20
[    3.403698] usb 1-6: Manufacturer: ITE Tech. Inc.
[    3.440852] usb 7-1.2: new low-speed USB device number 3 using xhci_hcd
[    3.449444] hid-generic 0003:048D:5711.0001: hiddev96,hidraw0: USB HID =
v1.10 Device [ITE Tech. Inc. GIGABYTE Device ] on usb-0000:0c:00.0-6/input=
0
[    3.455242] hid-generic 0003:048D:5711.0002: hiddev97,hidraw1: USB HID =
v1.10 Device [ITE Tech. Inc. GIGABYTE Device ] on usb-0000:0c:00.0-6/input=
1
[    3.543284] usb 7-1.2: New USB device found: idVendor=3D04b4, idProduct=
=3D0033, bcdDevice=3D1.00
[    3.550282] usb 7-1.2: New USB device strings: Mfr=3D0, Product=3D0, Se=
rialNumber=3D0
[    3.612440] input: HID 04b4:0033 as /devices/pci0000:00/0000:00:08.1/00=
00:72:00.4/usb7/7-1/7-1.2/7-1.2:1.0/0003:04B4:0033.0003/input/input3
[    3.612638] hid-generic 0003:04B4:0033.0003: input,hidraw2: USB HID v1.=
00 Mouse [HID 04b4:0033] on usb-0000:72:00.4-1.2/input0
[    3.651069] usb 1-9: new high-speed USB device number 3 using xhci_hcd
[    3.683679] ata3: SATA link down (SStatus 0 SControl 300)
[    3.691128] usb 7-1.4: new low-speed USB device number 4 using xhci_hcd
[    3.711667]  sda: sda2 sda4 sda6 sda8 sda10 sda16 sda17 sda18 sda19 sda=
20 sda21 sda22 sda23 sda24 sda25 sda26 sda27 sda28 sda29 sda30 sda31 sda32=
 sda33 sda34 sda35 sda36 sda37 sda38 sda39 sda40 sda41 sda42 sda43 sda44
[    3.714188] sd 1:0:0:0: [sda] Attached SCSI disk
[    3.793266] usb 7-1.4: New USB device found: idVendor=3D046a, idProduct=
=3Dc098, bcdDevice=3D1.15
[    3.809184] usb 7-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[    3.809201] usb 7-1.4: Product: CHERRY Corded Device
[    3.809207] usb 7-1.4: Manufacturer: Cherry GmbH
[    3.879761] usb 1-9: New USB device found: idVendor=3D0489, idProduct=
=3De124, bcdDevice=3D1.00
[    3.899508] input: Cherry GmbH CHERRY Corded Device as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.4/usb7/7-1/7-1.4/7-1.4:1.0/0003:046A:C098.0004=
/input/input4
[    3.900682] usb 1-9: New USB device strings: Mfr=3D5, Product=3D6, Seri=
alNumber=3D7
[    3.900697] usb 1-9: Product: Wireless_Device
[    3.900703] usb 1-9: Manufacturer: MediaTek Inc.
[    3.900708] usb 1-9: SerialNumber: 000000000
[    3.951452] hid-generic 0003:046A:C098.0004: input,hidraw3: USB HID v1.=
11 Keyboard [Cherry GmbH CHERRY Corded Device] on usb-0000:72:00.4-1.4/inp=
ut0
[    3.959455] input: Cherry GmbH CHERRY Corded Device as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.4/usb7/7-1/7-1.4/7-1.4:1.1/0003:046A:C098.0005=
/input/input5
[    4.011463] hid-generic 0003:046A:C098.0005: input,hidraw4: USB HID v1.=
11 Device [Cherry GmbH CHERRY Corded Device] on usb-0000:72:00.4-1.4/input=
1
[    4.013682] ata4: SATA link down (SStatus 0 SControl 300)
[    4.024659] clk: Disabling unused clocks
[    4.024677] PM: genpd: Disabling unused power domains
[    4.024693] ALSA device list:
[    4.024698]   No soundcards found.
[    4.024724] Warning: unable to open an initial console.
[    4.026166] Freeing unused decrypted memory: 2036K
[    4.029310] Freeing unused kernel image (initmem) memory: 20944K
[    4.029341] Write protecting the kernel read-only data: 43008k
[    4.031312] Freeing unused kernel image (text/rodata gap) memory: 1236K
[    4.031575] Freeing unused kernel image (rodata/data gap) memory: 152K
[    4.074844] x86/mm: Checked W+X mappings: passed, no W+X pages found.
[    4.074854] Run /init as init process
[    4.074858]   with arguments:
[    4.074859]     /init
[    4.074860]     dolvm
[    4.074862]   with environment:
[    4.074863]     HOME=3D/
[    4.074864]     TERM=3Dlinux
[    4.074865]     crypt_root=3DLABEL=3Ddt8-luks
[    4.461155] udevd[1226]: starting version 3.2.14
[    4.462088] udevd[1227]: starting eudev-3.2.14
[    4.547075] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[    4.547123] thunderbolt 0000:71:00.0: 0:1: hotplug: scanning
[    4.547932] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[    4.548685] thunderbolt 0000:71:00.0: current switch config:
[    4.548694] thunderbolt 0000:71:00.0:  USB4 Switch: 8087:b26 (Revision:=
 3, TB Version: 32)
[    4.548699] thunderbolt 0000:71:00.0:   Max Port Number: 19
[    4.548702] thunderbolt 0000:71:00.0:   Config:
[    4.548704] thunderbolt 0000:71:00.0:    Upstream Port Number: 1 Depth:=
 0 Route String: 0x0 Enabled: 0, PlugEventsDelay: 10ms
[    4.548708] thunderbolt 0000:71:00.0:    unknown1: 0x0 unknown4: 0x0
[    4.551427] thunderbolt 0000:71:00.0: initializing Switch at 0x1 (depth=
: 1, up port: 1)
[    4.551626] thunderbolt 0000:71:00.0: 1: link: USB4
[    4.551629] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[    4.553821] thunderbolt 0000:71:00.0: 1: credit allocation parameters:
[    4.553823] thunderbolt 0000:71:00.0: 1:  USB3: 14
[    4.553826] thunderbolt 0000:71:00.0: 1:  DP AUX: 1
[    4.553829] thunderbolt 0000:71:00.0: 1:  DP main: 18
[    4.553831] thunderbolt 0000:71:00.0: 1:  PCIe: 32
[    4.557159] thunderbolt 0000:71:00.0: 1: DROM version: 1
[    4.557576] thunderbolt 0000:71:00.0: 1: uid: 0x643a0900808732fc
[    4.558100] thunderbolt 0000:71:00.0:  Port 1: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.558105] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.558107] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.558110] thunderbolt 0000:71:00.0:   NFC Credits: 0xc3c00000
[    4.558112] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.558708] thunderbolt 0000:71:00.0:  Port 2: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.558712] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.558714] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.558717] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[    4.558719] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.559243] thunderbolt 0000:71:00.0:  Port 3: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.559246] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.559249] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.559251] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[    4.559253] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.559823] thunderbolt 0000:71:00.0:  Port 4: 8086:b26 (Revision: 3, T=
B Version: 1, Type: Port (0x1))
[    4.559826] thunderbolt 0000:71:00.0:   Max hop id (in/out): 19/19
[    4.559828] thunderbolt 0000:71:00.0:   Max counters: 16
[    4.559831] thunderbolt 0000:71:00.0:   NFC Credits: 0x83c00000
[    4.559833] thunderbolt 0000:71:00.0:   Credits (total/control): 60/2
[    4.559835] thunderbolt 0000:71:00.0: 1:5: disabled by eeprom
[    4.559838] thunderbolt 0000:71:00.0: 1:6: disabled by eeprom
[    4.559840] thunderbolt 0000:71:00.0: 1:7: disabled by eeprom
[    4.559842] thunderbolt 0000:71:00.0: 1:8: disabled by eeprom
[    4.559959] thunderbolt 0000:71:00.0:  Port 9: 8086:b26 (Revision: 3, T=
B Version: 1, Type: PCIe (0x100102))
[    4.559963] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.559965] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.559967] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[    4.559970] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.560080] thunderbolt 0000:71:00.0:  Port 10: 8086:b26 (Revision: 3, =
TB Version: 1, Type: PCIe (0x100101))
[    4.560083] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.560086] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.560088] thunderbolt 0000:71:00.0:   NFC Credits: 0x40800000
[    4.560090] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.560093] thunderbolt 0000:71:00.0: 1:11: disabled by eeprom
[    4.560095] thunderbolt 0000:71:00.0: 1:12: disabled by eeprom
[    4.560332] thunderbolt 0000:71:00.0:  Port 13: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[    4.560336] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[    4.560338] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.560340] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.560343] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.560557] thunderbolt 0000:71:00.0:  Port 14: 8086:b26 (Revision: 1, =
TB Version: 1, Type: DP/HDMI (0xe0102))
[    4.560561] thunderbolt 0000:71:00.0:   Max hop id (in/out): 9/9
[    4.560563] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.560565] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.560567] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.560940] thunderbolt 0000:71:00.0:  Port 15: 8086:b26 (Revision: 1, =
TB Version: 1, Type: Inactive (0x0))
[    4.560944] thunderbolt 0000:71:00.0:   Max hop id (in/out): 0/0
[    4.560947] thunderbolt 0000:71:00.0:   Max counters: 0
[    4.560949] thunderbolt 0000:71:00.0:   NFC Credits: 0x0
[    4.560951] thunderbolt 0000:71:00.0:   Credits (total/control): 0/0
[    4.561062] thunderbolt 0000:71:00.0:  Port 16: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200102))
[    4.561065] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.561067] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.561069] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.561070] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.561179] thunderbolt 0000:71:00.0:  Port 17: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[    4.561182] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.561184] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.561185] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.561187] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.561296] thunderbolt 0000:71:00.0:  Port 18: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[    4.561298] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.561300] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.561302] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.561303] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.561420] thunderbolt 0000:71:00.0:  Port 19: 8086:b26 (Revision: 3, =
TB Version: 1, Type: USB (0x200101))
[    4.561422] thunderbolt 0000:71:00.0:   Max hop id (in/out): 8/8
[    4.561424] thunderbolt 0000:71:00.0:   Max counters: 2
[    4.561425] thunderbolt 0000:71:00.0:   NFC Credits: 0x800000
[    4.561427] thunderbolt 0000:71:00.0:   Credits (total/control): 8/0
[    4.561429] thunderbolt 0000:71:00.0: 1: running quirk_dp_credit_alloca=
tion
[    4.561536] thunderbolt 0000:71:00.0: 1: current link speed 20.0 Gb/s
[    4.561538] thunderbolt 0000:71:00.0: 1: current link width symmetric, =
single lane
[    4.561844] thunderbolt 0000:71:00.0: 1: CLx: current mode: disabled
[    4.564329] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[    4.564434] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[    4.565615] thunderbolt 0-1: new device found, vendor=3D0xd4 device=3D0=
xc052
[    4.565618] thunderbolt 0-1: DELL U3225QE
[    4.565732] thunderbolt 0000:71:00.0: 1: NVM version 44.83
[    4.566169] thunderbolt 0000:71:00.0: 0:2: is connected, link is not up=
 (state: 1), retrying...
[    4.569006] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[    4.569056] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[    4.671213] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[    4.673427] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[    4.673925] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[    4.675144] thunderbolt 0000:71:00.0: 1:1: total credits changed 60 -> =
120
[    4.675222] thunderbolt 0000:71:00.0: 1:2: total credits changed 60 -> =
0
[    4.675350] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[    4.677303] thunderbolt 0000:71:00.0: 0:1: reading NVM authentication s=
tatus of retimers
[    4.882416] thunderbolt 0000:71:00.0: 0:1: disabling sideband transacti=
ons
[    4.985603] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[    4.985611] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[    4.985616] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[    4.985769] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0xaef5200=
0
[    4.985777] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x000cbe1=
b
[    4.985780] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x03e8000=
0
[    4.986161] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0xc=
be1baef5
[    4.987024] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[    4.988822] thunderbolt 0000:71:00.0: 1:1: reading NVM authentication s=
tatus of retimers
[    5.082605] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[    5.193103] thunderbolt 0000:71:00.0: 1:1: disabling sideband transacti=
ons
[    5.296208] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.296390] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.296470] thunderbolt 0000:71:00.0: 1:16: available bandwidth for new=
 USB3 tunnel 36000/36000 Mb/s
[    5.296628] thunderbolt 0000:71:00.0: 1:16: maximum required bandwidth =
for USB3 tunnel 9000 Mb/s
[    5.296636] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[    5.296639] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[    5.297155] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[    5.297574] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[    5.297731] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[    5.297734] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[    5.297737] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[    5.297740] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[    5.297743] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[    5.297746] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.297951] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[    5.297953] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[    5.297956] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[    5.297959] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.297962] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.297965] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.298025] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[    5.298028] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[    5.298149] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[    5.298152] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[    5.298155] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[    5.298158] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[    5.298161] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[    5.298163] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.298376] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[    5.298379] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[    5.298382] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[    5.298385] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.298387] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.298390] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.298490] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[    5.298730] thunderbolt 0000:71:00.0: 1:3: is unplugged (state: 7)
[    5.298841] thunderbolt 0000:71:00.0: 1:13: DP adapter HPD set, queuing=
 hotplug
[    5.298902] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[    5.298907] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[    5.298913] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[    5.298917] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[    5.298976] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[    5.298979] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[    5.299058] thunderbolt 0000:71:00.0: 0:10: DP IN available
[    5.299118] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[    5.299540] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[    5.299543] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[    5.300042] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[    5.300477] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[    5.300711] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.300768] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[    5.300901] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.300956] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[    5.301011] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[    5.301019] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[    5.301383] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[    5.301387] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[    5.301554] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[    5.301558] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[    5.301771] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[    5.301774] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[    5.301776] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[    5.301779] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[    5.301782] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[    5.301785] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.301990] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[    5.301993] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[    5.301996] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[    5.301999] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.302001] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[    5.302004] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.302065] thunderbolt 0000:71:00.0: Video path activation complete
[    5.302068] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[    5.302223] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[    5.302226] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[    5.302229] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[    5.302232] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[    5.302234] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[    5.302237] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.302455] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[    5.302457] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[    5.302460] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[    5.302463] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.302466] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.302468] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.302529] thunderbolt 0000:71:00.0: AUX TX path activation complete
[    5.302532] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[    5.302644] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[    5.302647] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[    5.302650] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[    5.302653] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[    5.302655] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[    5.302658] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[    5.302872] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[    5.302875] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[    5.302877] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[    5.302880] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[    5.302883] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[    5.302886] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[    5.302987] thunderbolt 0000:71:00.0: AUX RX path activation complete
[    5.303361] thunderbolt 0000:71:00.0: 0:11: DP IN available
[    5.303429] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[    5.303432] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[    5.328636] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[    5.371272] usb 3-1: new high-speed USB device number 2 using xhci_hcd
[    5.406242] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[    5.412207] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[    5.412217] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[    5.412222] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[    5.413047] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[    5.413723] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[    5.413727] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[    5.413730] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[    5.414335] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[    5.414935] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.416363] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.417800] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.419081] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.420299] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.421516] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.422849] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.424065] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.425447] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.426751] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.427960] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.429301] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.430511] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.431727] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.432946] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.434373] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.435815] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.437025] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.438290] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.439655] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.440871] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.442255] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.443558] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.444768] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.445984] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.447204] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.448424] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.449705] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.451132] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.452533] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.453875] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.455085] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[    5.455089] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[    5.455094] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[    5.455718] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[    5.456446] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[    5.457039] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[    5.486239] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[    5.491721] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[    5.492877] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 1e c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[    5.493496] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[    5.494095] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[    5.495077] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[    5.495980] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[    5.496799] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[    5.496802] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[    5.497486] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[    5.498628] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[    5.499485] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[    5.500078] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[    5.500935] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[    5.500940] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[    5.500944] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[    5.500948] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[    5.501536] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[    5.502282] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[    5.503091] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[    5.503684] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[    5.504278] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[    5.504867] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[    5.505455] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[    5.506044] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[    5.506632] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[    5.507220] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[    5.507535] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[    5.507539] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[    5.507879] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[    5.508468] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[    5.508473] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[    5.541015] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[    5.541414] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[    5.541422] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[    5.541814] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.542264] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[    5.542325] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[    5.542626] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[    5.542631] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/10080 Mb/s
[    5.543241] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[    5.543682] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[    5.543688] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[    5.543690] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[    5.543769] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[    5.543772] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[    5.544718] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.544726] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.544732] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.544736] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.544741] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.544746] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.544754] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[    5.544758] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[    5.545500] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[    5.546305] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[    5.546898] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[    5.546902] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[    5.546906] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[    5.546910] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[    5.546913] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[    5.546919] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[    5.546923] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000798a149d is now Connected prev_sink=3D000000000=
0000000 edid same=3D0
[    5.548149] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[    5.548154] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    5.551712] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[    5.553768] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[    5.554367] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.554371] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[    5.555140] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.555144] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[    5.555595] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.556348] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[    5.557206] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[    5.558077] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[    5.561048] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[    5.561358] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[    5.561678] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[    5.561997] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 1e
[    5.567717] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[    5.591210] usb 3-1: New USB device found: idVendor=3D1d5c, idProduct=
=3D5801, bcdDevice=3D1.01
[    5.591731] usb 3-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    5.591735] usb 3-1: Product: USB2.0 Hub
[    5.591738] usb 3-1: Manufacturer: Fresco Logic, Inc.
[    5.598142] hub 3-1:1.0: USB hub found
[    5.598298] hub 3-1:1.0: 6 ports detected
[    5.600683] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[    5.604097] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[    5.621128] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[    5.623884] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[    5.640557] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[    5.640880] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.661953] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[    5.661974] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR3x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[    5.664135] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[    5.664737] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[    5.664745] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    5.665209] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D1
[    5.665216] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000798a149d
[    5.665229] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.665238] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.665245] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.665251] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.665257] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.665264] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.665874] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[    5.665882] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.665889] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.665895] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.665901] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.665907] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.665913] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.665920] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[    5.665926] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[    5.665931] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[    5.665935] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[    5.665945] amdgpu 0000:72:00.0: [drm:drm_sysfs_connector_hotplug_event=
] [CONNECTOR:456:DP-2] generating connector hotplug event
[    5.665969] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[    5.665982] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[    5.665989] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[    5.665995] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[    5.666001] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[    5.666007] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[    5.666013] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[    5.666018] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[    5.666024] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] status updated from disconnected to connected
[    5.666257] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[    5.666265] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[    5.666271] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[    5.666277] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[    5.666283] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[    5.666289] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[    5.666297] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[    5.666303] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[    5.666309] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[    5.666343] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666361] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666475] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666486] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[    5.666490] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666579] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666590] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[    5.666593] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666683] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666695] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[    5.666698] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666782] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666792] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666875] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666884] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.666966] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.666976] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667058] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667068] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667150] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667159] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667241] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667250] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667332] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667341] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667423] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667432] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.667523] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667535] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[    5.667645] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667657] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[    5.667753] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667765] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[    5.667846] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667855] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.667934] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.667942] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668030] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668042] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668115] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668122] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668195] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668201] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668276] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668283] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668358] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668365] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668440] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668447] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668522] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668529] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668604] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668611] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668685] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668693] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[    5.668785] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668797] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[    5.668889] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.668901] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[    5.668994] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669005] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[    5.669098] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669109] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[    5.669201] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669212] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[    5.669301] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669312] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[    5.669399] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669410] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[    5.669482] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669489] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[    5.669560] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669567] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[    5.669640] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669647] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[    5.669733] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669745] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[    5.669833] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669845] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[    5.669931] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.669942] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[    5.670028] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670040] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[    5.670113] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670120] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[    5.670191] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670197] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[    5.670268] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670274] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[    5.670360] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670372] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.670442] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670449] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.670519] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670526] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.670596] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670602] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[    5.670688] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.670699] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[    5.670788] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[    5.670793] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[    5.670797] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[    5.670802] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[    5.670806] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[    5.670810] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.670814] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.670818] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[    5.670822] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.670825] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[    5.670829] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[    5.670833] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[    5.670837] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[    5.670841] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[    5.670845] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[    5.670849] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[    5.670853] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[    5.670857] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[    5.670861] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[    5.670865] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[    5.670869] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[    5.670872] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[    5.670876] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[    5.670880] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[    5.670884] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[    5.670888] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[    5.670892] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[    5.670896] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[    5.670900] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[    5.670904] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[    5.670908] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[    5.670912] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[    5.670916] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[    5.670920] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[    5.670924] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[    5.670928] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[    5.670932] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[    5.670936] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[    5.670939] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[    5.670943] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[    5.670947] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[    5.670951] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[    5.670955] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[    5.670959] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[    5.670963] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[    5.670967] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[    5.670971] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[    5.670975] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[    5.670979] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[    5.670983] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[    5.670987] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[    5.670991] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[    5.670994] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[    5.670998] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[    5.671001] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[    5.671005] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[    5.671008] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[    5.671012] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[    5.671016] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[    5.671019] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[    5.671022] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[    5.671026] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[    5.671029] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[    5.671033] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[    5.671036] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[    5.671041] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[    5.671046] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[    5.671050] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 16384x16384 config
[    5.671054] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[    5.671061] amdgpu 0000:72:00.0: [drm:__drm_fb_helper_initial_config_an=
d_unlock] test CRTC 0 primary plane
[    5.671067] amdgpu 0000:72:00.0: [drm:drm_fbdev_ttm_driver_fbdev_probe]=
 surface width(3840), height(2160) and bpp(32)
[    5.671159] amdgpu 0000:72:00.0: [drm:drm_mode_addfb2] [FB:500]
[    5.673446] fbcon: amdgpudrmfb (fb0) is primary device
[    5.673665] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[    5.673682] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.674092] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[    5.674102] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[    5.674126] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000b9c88dd7
[    5.674167] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674171] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674173] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674182] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674185] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674187] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674189] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674192] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674194] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.674692] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[    5.674700] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
000021543f9b: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[    5.674706] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[    5.674709] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[    5.674711] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[    5.674713] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[    5.674863] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[    5.674899] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[    5.674907] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[    5.674912] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[    5.674916] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[    5.674955] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[    5.674964] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[    5.674986] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[    5.674990] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[    5.675011] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[    5.675015] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[    5.675037] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[    5.675040] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[    5.675159] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[    5.675165] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[    5.675171] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[    5.675771] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[    5.675776] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[    5.676267] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(0000000053f654ac) mode(1)
[    5.692057] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[    5.692819] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[    5.693561] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[    5.694154] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[    5.697550] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[    5.699535] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[    5.700128] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[    5.700131] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[    5.700738] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.700741] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[    5.701340] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[    5.701344] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[    5.701717] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.702327] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[    5.702925] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[    5.703525] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[    5.706817] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[    5.707125] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[    5.707444] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[    5.712291] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[    5.722703] usb 4-1: new SuperSpeed Plus Gen 2x1 USB device number 2 us=
ing xhci_hcd
[    5.744972] usb 4-1: New USB device found: idVendor=3D8087, idProduct=
=3D0b40, bcdDevice=3D12.34
[    5.745801] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[    5.746649] usb 4-1: New USB device strings: Mfr=3D1, Product=3D2, Seri=
alNumber=3D0
[    5.746654] usb 4-1: Product: USB3.0 Hub
[    5.746656] usb 4-1: Manufacturer: Intel Corporation.
[    5.749129] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[    5.753326] hub 4-1:1.0: USB hub found
[    5.753648] hub 4-1:1.0: 4 ports detected
[    5.766413] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[    5.768595] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[    5.785294] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[    5.785613] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[    5.802211] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[    5.802229] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[    5.802248] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[    5.802991] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[    5.803416] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[    5.803421] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[    5.804362] [drm:mod_hdcp_add_display] [Link 0] > HDCP_INITIALIZED
[    5.804486] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[    5.804489] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[    5.804492] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[    5.804495] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[    5.804498] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[    5.804526] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[    5.804675] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[    5.804681] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[    5.804685] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[    5.804688] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[    5.804691] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[    5.804693] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[    5.804697] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[    5.805848] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[    5.810510] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[    5.810514] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[    5.810518] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[    5.810522] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[    5.810526] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[    5.811061] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[    5.811075] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[    5.826517] Console: switching to colour frame buffer device 240x67
[    5.826615] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[    5.826691] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826694] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826697] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826704] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826707] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826709] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826711] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826714] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826716] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[    5.826744] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[    5.826747] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[    5.826750] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[    5.826753] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[    5.826755] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[    5.826758] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[    5.826765] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[    5.864448] amdgpu 0000:72:00.0: [drm] fb0: amdgpudrmfb frame buffer de=
vice
[    5.864451] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[    6.151019] usb 3-1.4: new high-speed USB device number 3 using xhci_hc=
d
[    6.251709] usb 3-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D4206, bcdDevice=3D6.25
[    6.252540] usb 3-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[    6.252548] usb 3-1.4: Product: USB4206 Smart Hub
[    6.252551] usb 3-1.4: Manufacturer: Microchip
[    6.258966] hub 3-1.4:1.0: USB hub found
[    6.259192] hub 3-1.4:1.0: 5 ports detected
[    6.331610] usb 4-1.4: new SuperSpeed Plus Gen 2x1 USB device number 3 =
using xhci_hcd
[    6.352938] usb 4-1.4: New USB device found: idVendor=3D0424, idProduct=
=3D7206, bcdDevice=3D6.25
[    6.354186] usb 4-1.4: New USB device strings: Mfr=3D1, Product=3D2, Se=
rialNumber=3D0
[    6.354191] usb 4-1.4: Product: USB7206 Smart Hub
[    6.354194] usb 4-1.4: Manufacturer: Microchip
[    6.360516] hub 4-1.4:1.0: USB hub found
[    6.360953] hub 4-1.4:1.0: 4 ports detected
[    6.561233] usb 3-1.4.1: new high-speed USB device number 4 using xhci_=
hcd
[    6.663997] usb 3-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D4252, bcdDevice=3D2.33
[    6.667159] usb 3-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    6.667169] usb 3-1.4.1: Product: USB4206 Smart Hub
[    6.667173] usb 3-1.4.1: Manufacturer: Microchip
[    6.675014] hub 3-1.4.1:1.0: USB hub found
[    6.675242] hub 3-1.4.1:1.0: 5 ports detected
[    6.742414] usb 4-1.4.1: new SuperSpeed Plus Gen 2x1 USB device number =
4 using xhci_hcd
[    6.774704] usb 4-1.4.1: New USB device found: idVendor=3D0424, idProdu=
ct=3D7252, bcdDevice=3D2.33
[    6.776721] usb 4-1.4.1: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    6.776731] usb 4-1.4.1: Product: USB7206 Smart Hub
[    6.776735] usb 4-1.4.1: Manufacturer: Microchip
[    6.785698] hub 4-1.4.1:1.0: USB hub found
[    6.786292] hub 4-1.4.1:1.0: 4 ports detected
[    6.893598] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[    7.552213] usb 4-1.4.3: new SuperSpeed Plus Gen 2x1 USB device number =
5 using xhci_hcd
[    7.574891] usb 4-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D7216, bcdDevice=3D2.43
[    7.576492] usb 4-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    7.576498] usb 4-1.4.3: Product: USB7216 Smart Hub
[    7.576501] usb 4-1.4.3: Manufacturer: Microchip
[    7.585647] hub 4-1.4.3:1.0: USB hub found
[    7.585997] hub 4-1.4.3:1.0: 3 ports detected
[    7.651069] usb 3-1.4.1.5: new high-speed USB device number 6 using xhc=
i_hcd
[    7.692548] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[    7.755393] usb 3-1.4.1.5: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[    7.762586] usb 3-1.4.1.5: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[    7.762594] usb 3-1.4.1.5: Product: USB2 Controller Hub
[    7.762598] usb 3-1.4.1.5: Manufacturer: Microchip Tech
[    7.831052] usb 3-1.4.3: new high-speed USB device number 7 using xhci_=
hcd
[    7.851263] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[    7.851287] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[    7.933980] usb 3-1.4.3: New USB device found: idVendor=3D0424, idProdu=
ct=3D4216, bcdDevice=3D2.43
[    7.937750] usb 3-1.4.3: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    7.937757] usb 3-1.4.3: Product: USB4216 Smart Hub
[    7.937761] usb 3-1.4.3: Manufacturer: Microchip
[    7.948170] hub 3-1.4.3:1.0: USB hub found
[    7.948377] hub 3-1.4.3:1.0: 4 ports detected
[    8.012367] usb 4-1.4.2: new SuperSpeed USB device number 6 using xhci_=
hcd
[    8.032531] usb 4-1.4.2: New USB device found: idVendor=3D0bda, idProdu=
ct=3D8156, bcdDevice=3D31.10
[    8.034527] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 2 interface 0 altsetting 0 ep 0x83: setting to 16
[    8.035498] usb 4-1.4.2: Int endpoint with wBytesPerInterval of 8 in co=
nfig 3 interface 0 altsetting 0 ep 0x83: setting to 16
[    8.036505] usb 4-1.4.2: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D6
[    8.036509] usb 4-1.4.2: Product: USB 10/100/1G/2.5G LAN
[    8.036512] usb 4-1.4.2: Manufacturer: Realtek
[    8.036515] usb 4-1.4.2: SerialNumber: 0113000001
[    8.111029] usb 3-1.4.5: new high-speed USB device number 8 using xhci_=
hcd
[    8.211346] usb 3-1.4.5: New USB device found: idVendor=3D0424, idProdu=
ct=3D7260, bcdDevice=3D6.25
[    8.212159] usb 3-1.4.5: New USB device strings: Mfr=3D1, Product=3D2, =
SerialNumber=3D0
[    8.212165] usb 3-1.4.5: Product: USB2 Controller Hub
[    8.212169] usb 3-1.4.5: Manufacturer: Microchip Tech
[    8.232787] hid-generic 0003:0424:7260.0006: hiddev98,hidraw5: USB HID =
v1.10 Device [Microchip Tech USB2 Controller Hub] on usb-0000:70:00.0-1.4.=
5/input1
[    8.671134] usb 3-1.4.3.4: new high-speed USB device number 9 using xhc=
i_hcd
[    8.774925] usb 3-1.4.3.4: New USB device found: idVendor=3D0424, idPro=
duct=3D7240, bcdDevice=3D2.09
[    8.783357] usb 3-1.4.3.4: New USB device strings: Mfr=3D1, Product=3D2=
, SerialNumber=3D0
[    8.783364] usb 3-1.4.3.4: Product: USB2 Controller Hub
[    8.783368] usb 3-1.4.3.4: Manufacturer: Microchip Tech
[   23.333297] PM: Image not found (code -22)
[   23.364069] XFS (dm-3): Mounting V5 Filesystem 2dde3c3b-d250-4709-a1fd-=
a1fc7da7be51
[   23.371089] XFS (dm-3): Ending clean mount
[   24.762156] ACPI Warning: SystemIO range 0x0000000000000B00-0x000000000=
0000B08 conflicts with OpRegion 0x0000000000000B00-0x0000000000000B0F (\GS=
A1.SMBI) (20260408/utaddress-204)
[   24.762170] ACPI: OSL: Resource conflict; ACPI support missing from dri=
ver?
[   24.771374] r8169 0000:05:00.0 enp5s0: renamed from eth0
[   24.783345] snd_hda_intel 0000:72:00.1: enabling device (0000 -> 0002)
[   24.785055] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   24.785215] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   24.785224] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   24.785227] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   24.785235] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   24.785238] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   24.785241] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   24.785244] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   24.785247] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   24.785250] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   24.785282] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   24.785286] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   24.785290] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   24.785293] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   24.785297] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   24.785301] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   24.786969] snd_hda_intel 0000:72:00.6: enabling device (0000 -> 0002)
[   24.797294] amdxdna 0000:73:00.1: [drm] Load firmware amdnpu/1502_00/np=
u_7.sbin
[   24.797304] amdxdna 0000:73:00.1: enabling device (0000 -> 0002)
[   24.798718] snd_hda_intel 0000:72:00.1: bound 0000:72:00.0 (ops 0xfffff=
fff82bd4740)
[   24.799527] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[   24.799541] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[   24.799546] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[   24.799551] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[   24.803767] amdxdna 0000:73:00.1: [drm:aiem_psp_create [amdxdna]] no ce=
rt fw
[   24.804089] input: HD-Audio Generic HDMI/DP,pcm=3D3 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input6
[   24.804170] input: HD-Audio Generic HDMI/DP,pcm=3D7 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input7
[   24.804252] input: HD-Audio Generic HDMI/DP,pcm=3D8 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input8
[   24.804337] input: HD-Audio Generic HDMI/DP,pcm=3D9 as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.1/sound/card0/input9
[   24.804861] mt7925e 0000:06:00.0: enabling device (0000 -> 0002)
[   24.807981] mt7925e 0000:06:00.0: ASIC revision: 79250000
[   24.810967] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   24.812124] usbcore: registered new device driver r8152-cfgselector
[   24.824343] snd_hda_codec_alc882 hdaudioC1D0: autoconfig for ALC1220: l=
ine_outs=3D1 (0x14/0x0/0x0/0x0/0x0) type:line
[   24.824349] snd_hda_codec_alc882 hdaudioC1D0:    speaker_outs=3D0 (0x0/=
0x0/0x0/0x0/0x0)
[   24.824352] snd_hda_codec_alc882 hdaudioC1D0:    hp_outs=3D1 (0x1b/0x0/=
0x0/0x0/0x0)
[   24.824354] snd_hda_codec_alc882 hdaudioC1D0:    mono: mono_out=3D0x0
[   24.824356] snd_hda_codec_alc882 hdaudioC1D0:    dig-out=3D0x1e/0x0
[   24.824358] snd_hda_codec_alc882 hdaudioC1D0:    inputs:
[   24.824361] snd_hda_codec_alc882 hdaudioC1D0:      Rear Mic=3D0x18
[   24.824363] snd_hda_codec_alc882 hdaudioC1D0:      Front Mic=3D0x19
[   24.833483] it87: it87 driver version <not provided>
[   24.833711] it87: Found IT8696E chip at 0xa40, revision 0
[   24.833811] it87: Beeping is supported
[   24.833866] ACPI Warning: SystemIO range 0x0000000000000A45-0x000000000=
0000A46 conflicts with OpRegion 0x0000000000000A45-0x0000000000000A46 (\GS=
A1.SIO1) (20260408/utaddress-204)
[   24.833873] ACPI: OSL: Resource conflict; ACPI support missing from dri=
ver?
[   24.843055] input: HD-Audio Generic Rear Mic as /devices/pci0000:00/000=
0:00:08.1/0000:72:00.6/sound/card1/input10
[   24.843130] input: HD-Audio Generic Front Mic as /devices/pci0000:00/00=
00:00:08.1/0000:72:00.6/sound/card1/input11
[   24.843199] input: HD-Audio Generic Line Out as /devices/pci0000:00/000=
0:00:08.1/0000:72:00.6/sound/card1/input12
[   24.843261] input: HD-Audio Generic Front Headphone as /devices/pci0000=
:00/0000:00:08.1/0000:72:00.6/sound/card1/input13
[   24.852888] Bluetooth: Core ver 2.22
[   24.852905] NET: Registered PF_BLUETOOTH protocol family
[   24.852906] Bluetooth: HCI device and connection manager initialized
[   24.852909] Bluetooth: HCI socket layer initialized
[   24.852911] Bluetooth: L2CAP socket layer initialized
[   24.852915] Bluetooth: SCO socket layer initialized
[   24.857644] btusb 1-9:1.2: failed to enumerate endpoints
[   24.857700] usbcore: registered new interface driver btusb
[   24.868992] Bluetooth: hci0: Loading BT firmware: mediatek/mt7925/BT_RA=
M_CODE_MT7925_1_1_hdr.bin
[   24.868997] Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build T=
ime: 20261016233221
[   24.880790] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[   24.880835] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[   24.880897] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[   24.880934] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[   24.880965] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[   24.880998] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[   24.881029] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[   24.881056] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[   24.881097] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[   24.881133] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[   24.881161] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[   24.881368] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[   24.884257] mt7925e 0000:06:00.0: Loading firmware patch: mediatek/mt79=
25/WIFI_MT7925_PATCH_MCU_1_1_hdr.bin
[   24.884566] mt7925e 0000:06:00.0: HW/SW Version: 0x8a108a10, Build Time=
: 20261016232915a
[   24.921139] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[   24.921291] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[   24.921368] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10e360000 size 0x2000
[   24.921397] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10e362000 size 0x2000
[   24.921424] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10e364000 size 0x2000
[   24.921450] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10e366000 size 0x2000
[   24.921475] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[   24.921632] [drm] Initialized amdxdna_accel_driver 0.10.0 for 0000:73:0=
0.1 on minor 0
[   24.925232] r8152-cfgselector 4-1.4.2: reset SuperSpeed USB device numb=
er 6 using xhci_hcd
[   25.053402] usbcore: registered new interface driver r8152
[   25.115558] r8152 4-1.4.2:1.0 enp112s0u1u4u2: renamed from eth0
[   25.223185] mt7925e 0000:06:00.0: WM Firmware Version: ____000000, Buil=
d Time: 20261016233029
[   25.353862] Adding 67108860k swap on /dev/mapper/vg08-dt8--swap.  Prior=
ity:-1 extents:1 across:67108860k SS
[   25.396852] XFS (dm-4): Mounting V5 Filesystem 2b1e7db6-c6c2-470d-9b1a-=
54ead199e432
[   25.404025] XFS (dm-4): Ending clean mount
[   25.407085] XFS (dm-5): Mounting V5 Filesystem 9369d250-8672-4de2-8555-=
cfd26954c434
[   25.414252] XFS (dm-5): Ending clean mount
[   25.678332] elogind-daemon[2885]: New seat seat0.
[   25.682522] elogind-daemon[2885]: Watching system buttons on /dev/input=
/event4 (Cherry GmbH CHERRY Corded Device)
[   25.685675] elogind-daemon[2885]: Watching system buttons on /dev/input=
/event1 (Power Button)
[   25.685689] elogind-daemon[2885]: Watching system buttons on /dev/input=
/event0 (Power Button)
[   25.835665] mt7925e 0000:06:00.0 wlp6s0: renamed from wlan0
[   26.135532] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[   26.135535] Bluetooth: BNEP filters: protocol multicast
[   26.135539] Bluetooth: BNEP socket layer initialized
[   26.187756] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[   26.187876] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[   26.188008] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[   26.188010] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[   26.188012] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   26.188014] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[   26.188016] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   26.188017] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   26.188189] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   26.188191] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[   26.188193] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[   26.188195] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   26.188197] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   26.188198] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   26.188253] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[   26.188255] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[   26.188343] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[   26.188344] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[   26.188346] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[   26.188348] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[   26.188349] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   26.188351] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   26.188544] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   26.188546] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[   26.188548] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   26.188550] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   26.188551] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   26.188553] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   26.188649] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[   26.680733] r8169 0000:05:00.0 enp5s0: PHY [r8169-0-500:00] driver [Rea=
ltek Internal NBASE-T PHY] (irq=3DMAC)
[   26.707548] Bluetooth: hci0: Device setup in 1806522 usecs
[   26.707555] Bluetooth: hci0: HCI Enhanced Setup Synchronous Connection =
command is advertised, but not supported.
[   26.876945] Bluetooth: hci0: AOSP extensions version v1.00
[   26.876953] Bluetooth: hci0: AOSP quality report is supported
[   26.877356] Bluetooth: MGMT ver 1.23
[   27.251343] pcieport 0000:0f:00.0: pciehp: Slot(0): Card present
[   27.251350] pcieport 0000:0f:00.0: pciehp: Slot(0): Link Up
[   27.391085] pci 0000:10:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Upstream Port
[   27.391135] pci 0000:10:00.0: PCI bridge to [bus 00]
[   27.391149] pci 0000:10:00.0:   bridge window [io  0x0000-0x0fff]
[   27.391156] pci 0000:10:00.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   27.391175] pci 0000:10:00.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   27.391197] pci 0000:10:00.0: enabling Extended Tags
[   27.391402] pci 0000:10:00.0: supports D1 D2
[   27.391405] pci 0000:10:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[   27.404414] pci 0000:10:00.0: 2.000 Gb/s available PCIe bandwidth, limi=
ted by 2.5 GT/s PCIe x1 link at 0000:0f:00.0 (capable of 8.000 Gb/s with 2=
.5 GT/s PCIe x4 link)
[   27.404633] pci 0000:10:00.0: Adding to iommu group 26
[   27.404689] pcieport 0000:0f:00.0: ASPM: current common clock configura=
tion is inconsistent, reconfiguring
[   27.431024] pci 0000:10:00.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   27.431270] pci 0000:11:00.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   27.431317] pci 0000:11:00.0: PCI bridge to [bus 00]
[   27.431330] pci 0000:11:00.0:   bridge window [io  0x0000-0x0fff]
[   27.431337] pci 0000:11:00.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   27.431357] pci 0000:11:00.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   27.431382] pci 0000:11:00.0: enabling Extended Tags
[   27.431591] pci 0000:11:00.0: supports D1 D2
[   27.431592] pci 0000:11:00.0: PME# supported from D0 D1 D2 D3hot D3cold
[   27.431920] pci 0000:11:00.0: Adding to iommu group 26
[   27.432055] pci 0000:11:01.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   27.432097] pci 0000:11:01.0: PCI bridge to [bus 00]
[   27.432108] pci 0000:11:01.0:   bridge window [io  0x0000-0x0fff]
[   27.432113] pci 0000:11:01.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   27.432130] pci 0000:11:01.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   27.432153] pci 0000:11:01.0: enabling Extended Tags
[   27.432337] pci 0000:11:01.0: supports D1 D2
[   27.432338] pci 0000:11:01.0: PME# supported from D0 D1 D2 D3hot D3cold
[   27.432645] pci 0000:11:01.0: Adding to iommu group 26
[   27.432775] pci 0000:11:02.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   27.432818] pci 0000:11:02.0: PCI bridge to [bus 00]
[   27.432828] pci 0000:11:02.0:   bridge window [io  0x0000-0x0fff]
[   27.432833] pci 0000:11:02.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   27.432850] pci 0000:11:02.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   27.432873] pci 0000:11:02.0: enabling Extended Tags
[   27.433054] pci 0000:11:02.0: supports D1 D2
[   27.433056] pci 0000:11:02.0: PME# supported from D0 D1 D2 D3hot D3cold
[   27.433361] pci 0000:11:02.0: Adding to iommu group 26
[   27.433490] pci 0000:11:03.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   27.433531] pci 0000:11:03.0: PCI bridge to [bus 00]
[   27.433542] pci 0000:11:03.0:   bridge window [io  0x0000-0x0fff]
[   27.433547] pci 0000:11:03.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   27.433564] pci 0000:11:03.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   27.433586] pci 0000:11:03.0: enabling Extended Tags
[   27.433770] pci 0000:11:03.0: supports D1 D2
[   27.433771] pci 0000:11:03.0: PME# supported from D0 D1 D2 D3hot D3cold
[   27.434081] pci 0000:11:03.0: Adding to iommu group 26
[   27.434211] pci 0000:11:04.0: [8086:0b26] type 01 class 0x060400 PCIe S=
witch Downstream Port
[   27.434254] pci 0000:11:04.0: PCI bridge to [bus 00]
[   27.434264] pci 0000:11:04.0:   bridge window [io  0x0000-0x0fff]
[   27.434269] pci 0000:11:04.0:   bridge window [mem 0x00000000-0x000ffff=
f]
[   27.434288] pci 0000:11:04.0:   bridge window [mem 0x00000000-0x000ffff=
f 64bit pref]
[   27.434312] pci 0000:11:04.0: enabling Extended Tags
[   27.434501] pci 0000:11:04.0: supports D1 D2
[   27.434503] pci 0000:11:04.0: PME# supported from D0 D1 D2 D3hot D3cold
[   27.434808] pci 0000:11:04.0: Adding to iommu group 26
[   27.434894] pci 0000:10:00.0: PCI bridge to [bus 11-3f]
[   27.434915] pci 0000:11:00.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   27.434928] pci 0000:11:01.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   27.434940] pci 0000:11:02.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   27.434951] pci 0000:11:03.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   27.434964] pci 0000:11:04.0: bridge configuration invalid ([bus 00-00]=
), reconfiguring
[   27.435060] pci 0000:11:00.0: PCI bridge to [bus 12-3f]
[   27.435080] pci_bus 0000:12: busn_res: [bus 12-3f] end is updated to 12
[   27.435171] pci 0000:11:01.0: PCI bridge to [bus 13-3f]
[   27.435190] pci_bus 0000:13: busn_res: [bus 13-3f] end is updated to 21
[   27.435286] pci 0000:11:02.0: PCI bridge to [bus 22-3f]
[   27.435305] pci_bus 0000:22: busn_res: [bus 22-3f] end is updated to 30
[   27.435393] pci 0000:11:03.0: PCI bridge to [bus 31-3f]
[   27.435412] pci_bus 0000:31: busn_res: [bus 31-3f] end is updated to 3e
[   27.435501] pci 0000:11:04.0: PCI bridge to [bus 3f]
[   27.435520] pci_bus 0000:3f: busn_res: [bus 3f] end is updated to 3f
[   27.435527] pci_bus 0000:11: busn_res: [bus 11-3f] end is updated to 3f
[   27.435535] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref] to [bus 12] (unused)
[   27.435537] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff] to [bus 12] (unused)
[   27.435539] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 13-21] add_size 200000 add_align 100000
[   27.435541] pci 0000:11:01.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 13-21] add_size 200000 add_align 100000
[   27.435543] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 22-30] add_size 200000 add_align 100000
[   27.435545] pci 0000:11:02.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 22-30] add_size 200000 add_align 100000
[   27.435547] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 31-3e] add_size 200000 add_align 100000
[   27.435549] pci 0000:11:03.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 31-3e] add_size 200000 add_align 100000
[   27.435551] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref] to [bus 3f] (unused)
[   27.435553] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff] to [bus 3f] (unused)
[   27.435558] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff =
64bit pref] to [bus 11-3f] add_size 600000 add_align 100000
[   27.435562] pci 0000:10:00.0: bridge window [mem 0x00100000-0x000fffff]=
 to [bus 11-3f] add_size 600000 add_align 100000
[   27.435568] pci 0000:10:00.0: bridge window [mem 0xc4000000-0xdbffffff]=
: assigned
[   27.435570] pci 0000:10:00.0: bridge window [mem 0xd800000000-0xf7fffff=
fff 64bit pref]: assigned
[   27.435572] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   27.435574] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   27.435577] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   27.435578] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   27.435583] pci 0000:11:01.0: bridge window [mem 0xc4000000-0xcbefffff]=
: assigned
[   27.435585] pci 0000:11:01.0: bridge window [mem 0xd800000000-0xe2aa9ff=
fff 64bit pref]: assigned
[   27.435587] pci 0000:11:02.0: bridge window [mem 0xcbf00000-0xd3dfffff]=
: assigned
[   27.435589] pci 0000:11:02.0: bridge window [mem 0xe2aaa00000-0xed553ff=
fff 64bit pref]: assigned
[   27.435591] pci 0000:11:03.0: bridge window [mem 0xd3e00000-0xdbcfffff]=
: assigned
[   27.435592] pci 0000:11:03.0: bridge window [mem 0xed55400000-0xf7ffdff=
fff 64bit pref]: assigned
[   27.435594] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435595] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435597] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435598] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435600] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435602] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435603] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435605] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435606] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435608] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435611] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435612] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435614] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435615] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435617] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435618] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435620] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435621] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435623] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435624] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435626] pci 0000:11:00.0: PCI bridge to [bus 12]
[   27.435644] pci 0000:11:01.0: PCI bridge to [bus 13-21]
[   27.435651] pci 0000:11:01.0:   bridge window [mem 0xc4000000-0xcbeffff=
f]
[   27.435657] pci 0000:11:01.0:   bridge window [mem 0xd800000000-0xe2aa9=
fffff 64bit pref]
[   27.435665] pci 0000:11:02.0: PCI bridge to [bus 22-30]
[   27.435672] pci 0000:11:02.0:   bridge window [mem 0xcbf00000-0xd3dffff=
f]
[   27.435677] pci 0000:11:02.0:   bridge window [mem 0xe2aaa00000-0xed553=
fffff 64bit pref]
[   27.435686] pci 0000:11:03.0: PCI bridge to [bus 31-3e]
[   27.435693] pci 0000:11:03.0:   bridge window [mem 0xd3e00000-0xdbcffff=
f]
[   27.435698] pci 0000:11:03.0:   bridge window [mem 0xed55400000-0xf7ffd=
fffff 64bit pref]
[   27.435706] pci 0000:11:04.0: PCI bridge to [bus 3f]
[   27.435724] pci 0000:10:00.0: PCI bridge to [bus 11-3f]
[   27.435730] pci 0000:10:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[   27.435735] pci 0000:10:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[   27.435744] pcieport 0000:0f:00.0: PCI bridge to [bus 10-3f]
[   27.435746] pcieport 0000:0f:00.0:   bridge window [io  0xb000-0xdfff]
[   27.435750] pcieport 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdb=
ffffff]
[   27.435753] pcieport 0000:0f:00.0:   bridge window [mem 0xd800000000-0x=
f7ffffffff 64bit pref]
[   27.435757] PCI: No. 2 try to assign unassigned res
[   27.435759] pcieport 0000:0f:00.0: bridge window [io  0xb000-0xdfff]: r=
eleasing
[   27.435763] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref disabled] to [bus 12] (unused)
[   27.435765] pci 0000:11:00.0: disabling bridge window [mem 0x00000000-0=
x000fffff disabled] to [bus 12] (unused)
[   27.435768] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff 64bit pref disabled] to [bus 3f] (unused)
[   27.435769] pci 0000:11:04.0: disabling bridge window [mem 0x00000000-0=
x000fffff disabled] to [bus 3f] (unused)
[   27.435774] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: can=
't assign; no space
[   27.435776] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: fai=
led to assign
[   27.435778] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: can=
't assign; no space
[   27.435779] pcieport 0000:0f:00.0: bridge window [io  size 0x5000]: fai=
led to assign
[   27.435781] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   27.435783] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   27.435785] pci 0000:10:00.0: bridge window [io  size 0x5000]: can't as=
sign; no space
[   27.435786] pci 0000:10:00.0: bridge window [io  size 0x5000]: failed t=
o assign
[   27.435790] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435791] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435793] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435794] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435796] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435797] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435799] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435801] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435802] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435804] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435806] pci 0000:11:00.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435807] pci 0000:11:00.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435809] pci 0000:11:01.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435810] pci 0000:11:01.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435812] pci 0000:11:02.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435813] pci 0000:11:02.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435815] pci 0000:11:03.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435816] pci 0000:11:03.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435818] pci 0000:11:04.0: bridge window [io  size 0x1000]: can't as=
sign; no space
[   27.435819] pci 0000:11:04.0: bridge window [io  size 0x1000]: failed t=
o assign
[   27.435822] pci 0000:11:00.0: PCI bridge to [bus 12]
[   27.435839] pci 0000:11:01.0: PCI bridge to [bus 13-21]
[   27.435846] pci 0000:11:01.0:   bridge window [mem 0xc4000000-0xcbeffff=
f]
[   27.435851] pci 0000:11:01.0:   bridge window [mem 0xd800000000-0xe2aa9=
fffff 64bit pref]
[   27.435860] pci 0000:11:02.0: PCI bridge to [bus 22-30]
[   27.435866] pci 0000:11:02.0:   bridge window [mem 0xcbf00000-0xd3dffff=
f]
[   27.435871] pci 0000:11:02.0:   bridge window [mem 0xe2aaa00000-0xed553=
fffff 64bit pref]
[   27.435880] pci 0000:11:03.0: PCI bridge to [bus 31-3e]
[   27.435887] pci 0000:11:03.0:   bridge window [mem 0xd3e00000-0xdbcffff=
f]
[   27.435892] pci 0000:11:03.0:   bridge window [mem 0xed55400000-0xf7ffd=
fffff 64bit pref]
[   27.435900] pci 0000:11:04.0: PCI bridge to [bus 3f]
[   27.435917] pci 0000:10:00.0: PCI bridge to [bus 11-3f]
[   27.435924] pci 0000:10:00.0:   bridge window [mem 0xc4000000-0xdbfffff=
f]
[   27.435929] pci 0000:10:00.0:   bridge window [mem 0xd800000000-0xf7fff=
fffff 64bit pref]
[   27.435937] pcieport 0000:0f:00.0: PCI bridge to [bus 10-3f]
[   27.435941] pcieport 0000:0f:00.0:   bridge window [mem 0xc4000000-0xdb=
ffffff]
[   27.435944] pcieport 0000:0f:00.0:   bridge window [mem 0xd800000000-0x=
f7ffffffff 64bit pref]
[   27.436240] pcieport 0000:10:00.0: enabling device (0000 -> 0002)
[   27.436854] pcieport 0000:11:01.0: enabling device (0000 -> 0002)
[   27.437011] pcieport 0000:11:01.0: pciehp: Slot #1 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[   27.437367] pcieport 0000:11:02.0: enabling device (0000 -> 0002)
[   27.437548] pcieport 0000:11:02.0: pciehp: Slot #2 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[   27.438001] pcieport 0000:11:03.0: enabling device (0000 -> 0002)
[   27.438140] pcieport 0000:11:03.0: pciehp: Slot #3 AttnBtn- PwrCtrl- MR=
L- AttnInd- PwrInd- HotPlug+ Surprise+ Interlock- NoCompl+ IbPresDis- LLAc=
tRep+
[   30.313480] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware=
 suspended
[   30.371072] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 400, H clock 800
[   30.391030] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Su=
spend done ret 0
[   32.958023] r8169 0000:05:00.0 enp5s0: configuring for phy/internal lin=
k mode
[   32.981151] bridge: filtering via arp/ip/ip6tables is no longer availab=
le by default. Update your scripts to load br_netfilter if you need this.
[   36.071432] r8169 0000:05:00.0 enp5s0: Link is Up - 1Gbps/Full - flow c=
ontrol off
[   39.308672] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   39.308762] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   39.308768] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   39.308771] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   39.308778] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   39.308782] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   39.308785] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   39.308788] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   39.308791] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   39.308794] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   39.308819] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   39.308824] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   39.308828] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   39.308831] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   39.308835] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   39.308839] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   44.690962] elogind-daemon[2885]: New session 2 of user achim.
[   44.732036] elogind-daemon[2885]: PID 4187 for service 'openrc-user' ui=
d 1001 inherited audit session 2 from its parent, ignoring inherited audit=
 ID.
[   62.948329] PM: suspend entry (deep)
[   62.960369] Filesystems sync: 0.012 seconds
[   62.966102] Freezing user space processes
[   62.967332] Freezing user space processes completed (elapsed 0.001 seco=
nds)
[   62.967337] OOM killer disabled.
[   62.967338] Freezing remaining freezable tasks
[   62.968472] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[   62.968508] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[   62.979947] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[   62.979960] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[   62.983835] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[   62.983849] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000e4ec9856
[   62.983865] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   62.983999] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[   62.984021] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[   62.984072] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   62.984076] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   62.984078] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[   62.984082] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[   62.984085] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   62.984095] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   62.984101] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[   62.984125] queueing ieee80211 work while going to suspend
[   62.996496] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[   62.996509] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[   62.996512] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[   62.996523] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   63.007478] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[   63.007694] ata2.00: Entering standby power mode
[   63.013163] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[   63.013176] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[   63.013211] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[   63.069205] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   63.069473] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   63.078352] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   63.078367] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   63.079066] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[   63.079662] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[   63.079681] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[   63.079686] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(000000008a9c9125) mode(1)
[   63.079693] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   63.079696] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   63.079698] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   63.080591] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[   63.080598] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   63.080603] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[   63.080606] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   63.080609] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   63.080614] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[   63.080646] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[   63.097804] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   63.127832] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   64.175316] PM: suspend devices took 1.200 seconds
[   64.363246] thunderbolt 0000:71:00.0: suspending...
[   64.363251] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[   64.364165] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[   64.364772] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[   64.364835] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[   64.365257] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[   64.365753] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[   64.366155] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[   64.366158] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[   64.366383] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   64.366513] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   64.366569] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[   64.366705] thunderbolt 0000:71:00.0: 0: suspending switch
[   64.366708] thunderbolt 0000:71:00.0: 1: suspending switch
[   64.366711] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[   64.367359] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[   64.368426] thunderbolt 0000:71:00.0: suspend finished
[   64.368429] thunderbolt 0000:71:00.0: stopping RX ring 0
[   64.368434] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[   64.368451] thunderbolt 0000:71:00.0: stopping TX ring 0
[   64.368456] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[   64.368468] thunderbolt 0000:71:00.0: control channel stopped
[   64.552809] ACPI: PM: Preparing to enter system sleep state S3
[   64.863476] ACPI: PM: Saving platform NVS memory
[   64.863950] Disabling non-boot CPUs ...
[   64.863952] Wakeup pending. Abort CPU freeze
[   64.863953] Non-boot CPUs are not disabled
[   64.863969] ACPI: PM: Waking up from system sleep state S3
[   65.057412] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[   65.341383] thunderbolt 0000:71:00.0: control channel starting...
[   65.341390] thunderbolt 0000:71:00.0: starting TX ring 0
[   65.341398] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[   65.341402] thunderbolt 0000:71:00.0: starting RX ring 0
[   65.341409] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[   65.341418] thunderbolt 0000:71:00.0: resuming...
[   65.341420] thunderbolt 0000:71:00.0: 0: resuming switch
[   65.341423] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[   65.341903] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   65.342078] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   65.342086] thunderbolt 0000:71:00.0: 0: disabling wakeup
[   65.345193] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[   65.345272] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[   65.345350] thunderbolt 0000:71:00.0: 0:1: is connected, link is not up=
 (state: 1), retrying...
[   65.359484] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[   65.360599] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[   65.447825] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[   65.448218] thunderbolt 0000:71:00.0: 1: resuming switch
[   65.448548] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[   65.449090] thunderbolt 0000:71:00.0: 1: link: USB4
[   65.449097] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[   65.449545] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[   65.449611] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[   65.449666] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   65.449670] thunderbolt 0000:71:00.0: 1: disabling wakeup
[   65.452019] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[   65.452804] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[   65.454254] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[   65.454364] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[   65.454374] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[   65.454714] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[   65.455318] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[   65.455742] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[   65.456025] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[   65.457273] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[   65.457879] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[   65.459140] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[   65.459866] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[   65.459869] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[   65.459872] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[   65.459963] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0xddc6c00=
0
[   65.459966] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x00003bb=
5
[   65.459968] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[   65.460326] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x3=
bb5ddc6
[   65.461206] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[   65.462165] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[   65.462168] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[   65.462301] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[   65.462431] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[   65.462931] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[   65.463365] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[   65.463521] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[   65.463524] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[   65.463526] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   65.463529] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[   65.463532] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[   65.463534] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.463740] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   65.463743] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[   65.463745] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[   65.463748] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   65.463750] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   65.463753] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.463813] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[   65.463815] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[   65.463927] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[   65.463929] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[   65.463932] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[   65.463935] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[   65.463937] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[   65.463939] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   65.464167] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   65.464170] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[   65.464172] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   65.464175] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   65.464177] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   65.464179] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.464275] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[   65.464453] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[   65.464456] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[   65.464591] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[   65.464851] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[   65.465007] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[   65.465009] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[   65.465011] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   65.465014] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[   65.465016] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[   65.465018] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.465240] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   65.465242] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[   65.465244] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[   65.465247] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   65.465249] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   65.465251] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.465311] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[   65.465314] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[   65.465420] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[   65.465423] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[   65.465425] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[   65.465427] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[   65.465429] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   65.465432] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.465645] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   65.465647] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[   65.465649] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   65.465652] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   65.465654] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   65.465656] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.465752] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[   65.465906] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[   65.567642] thunderbolt 0000:71:00.0: resume finished
[   65.567673] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[   65.567694] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[   65.567791] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[   65.567796] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[   65.567945] thunderbolt 0000:71:00.0: 0:10: DP IN available
[   65.568043] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[   65.568509] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[   65.568513] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[   65.569038] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[   65.569459] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[   65.569694] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   65.569749] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[   65.569885] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   65.569951] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[   65.570000] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[   65.570009] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[   65.570360] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[   65.570364] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[   65.570537] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[   65.570541] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[   65.570761] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[   65.570764] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[   65.570767] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[   65.570770] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[   65.570773] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[   65.570776] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   65.571004] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   65.571007] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[   65.571010] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[   65.571013] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   65.571015] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[   65.571018] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.571081] thunderbolt 0000:71:00.0: Video path activation complete
[   65.571083] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[   65.571240] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[   65.571243] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[   65.571245] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[   65.571248] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[   65.571251] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[   65.571253] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   65.571456] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   65.571457] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[   65.571459] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[   65.571461] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   65.571463] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   65.571464] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.571520] thunderbolt 0000:71:00.0: AUX TX path activation complete
[   65.571521] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[   65.571629] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[   65.571630] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[   65.571632] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[   65.571634] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[   65.571635] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[   65.571637] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   65.571850] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   65.571852] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[   65.571854] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[   65.571856] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   65.571857] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   65.571859] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   65.571954] thunderbolt 0000:71:00.0: AUX RX path activation complete
[   65.572351] thunderbolt 0000:71:00.0: 0:11: DP IN available
[   65.572411] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[   65.572413] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[   65.572419] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[   65.572423] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[   65.572426] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[   65.597559] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   65.682587] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   65.762705] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   65.763453] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[   65.763460] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[   65.765709] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[   65.765735] amdgpu 0000:72:00.0: PSP is resuming...
[   65.774841] nvme nvme0: D3 entry latency set to 10 seconds
[   65.778008] nvme nvme0: 16/0/0 default/read/poll queues
[   65.789766] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[   65.842635] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   65.922600] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.002438] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.082848] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.087722] ata1: SATA link down (SStatus 0 SControl 300)
[   66.087815] ata4: SATA link down (SStatus 0 SControl 300)
[   66.088602] ata3: SATA link down (SStatus 0 SControl 300)
[   66.162421] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.242422] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.247664] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[   66.254338] sd 1:0:0:0: [sda] Starting disk
[   66.261075] ata2.00: configured for UDMA/133
[   66.261157] ata2.00: Entering active power mode
[   66.322589] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.402495] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.482519] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.562525] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.586227] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[   66.595002] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[   66.595005] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[   66.595008] amdgpu 0000:72:00.0: SMU is resuming...
[   66.619692] amdgpu 0000:72:00.0: SMU is resumed successfully!
[   66.627069] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[   66.627095] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[   66.627938] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[   66.627946] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[   66.627951] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[   66.628583] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[   66.629270] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[   66.629274] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[   66.629276] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[   66.629878] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 02
[   66.629901] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   66.629909] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[   66.629913] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[   66.629917] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[   66.629961] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[   66.629966] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[   66.629988] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[   66.629991] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[   66.630012] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[   66.630015] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[   66.630037] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[   66.630040] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[   66.630372] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[   66.630390] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   66.630396] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   66.630400] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[   66.630407] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   66.630411] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   66.630415] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[   66.630419] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   66.630423] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   66.630426] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[   66.631239] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[   66.631243] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[   66.631245] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[   66.631883] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[   66.632574] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[   66.632578] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[   66.632581] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[   66.633189] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[   66.633796] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.635011] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.636229] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.637447] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.638666] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.639883] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.641092] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.642310] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.643528] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.644746] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.645426] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   66.645964] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.647182] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.648401] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.649619] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.650837] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.652055] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.653273] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.654491] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.655709] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.656927] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.658145] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.659357] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.660562] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.661767] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.662973] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.664178] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.665383] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.666588] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.667796] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.669001] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.670207] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.671412] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   66.671416] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[   66.671420] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[   66.672053] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[   66.672779] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[   66.673376] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[   66.708615] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[   66.708657] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[   66.708862] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[   66.708867] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[   66.709069] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   66.709353] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[   66.709399] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   66.709490] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 1e c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[   66.709647] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/25920 Mb/s
[   66.709651] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/10080 Mb/s
[   66.710082] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[   66.710227] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[   66.710602] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[   66.710605] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[   66.710606] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[   66.710674] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[   66.710676] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[   66.710677] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[   66.711408] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[   66.712007] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[   66.712603] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[   66.712608] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[   66.713201] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[   66.713934] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[   66.714566] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[   66.715163] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[   66.716022] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[   66.716027] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[   66.716030] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[   66.716034] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[   66.716630] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[   66.717227] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[   66.717835] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[   66.718424] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[   66.719029] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[   66.719627] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[   66.720222] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[   66.720812] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[   66.721406] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[   66.722003] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[   66.722316] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[   66.722320] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[   66.722659] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[   66.723257] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[   66.723261] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[   66.754523] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   66.754535] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   66.754542] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   66.754549] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   66.754555] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   66.754561] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   66.754574] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[   66.754579] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[   66.755179] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[   66.755806] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[   66.756397] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[   66.756400] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[   66.756405] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[   66.756408] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[   66.756411] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[   66.756416] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[   66.756419] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D000000008559adfc is now Connected prev_sink=3D000000007=
98a149d edid same=3D1
[   66.758124] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   66.758129] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   66.761365] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[   66.763482] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[   66.764085] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   66.764089] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[   66.764693] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   66.764697] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[   66.765003] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   66.765605] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[   66.766207] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[   66.766811] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[   66.769714] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[   66.770030] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[   66.770346] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 1e
[   66.775075] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[   66.805046] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[   66.808426] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[   66.825615] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[   66.827722] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[   66.844255] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[   66.844564] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   66.858240] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[   66.858253] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR3x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[   66.860339] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[   66.860938] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   66.860945] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   66.861666] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D1
[   66.861672] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
0000008559adfc
[   66.861681] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   66.861688] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   66.861693] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   66.861697] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   66.861701] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   66.861706] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   66.862303] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[   66.862308] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   66.862312] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   66.862316] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   66.862321] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   66.862325] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   66.862329] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   66.862334] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[   66.862338] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[   66.862341] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[   66.862344] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[   66.862365] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   66.862377] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   66.862380] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   66.862385] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   66.862389] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[   66.862399] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   66.862410] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   66.862413] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   66.862417] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   66.862420] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[   66.862431] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   66.862441] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   66.862445] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   66.862448] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   66.862452] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[   66.862462] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   66.862473] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   66.862476] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   66.862479] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   66.862483] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[   66.862563] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   66.862579] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   66.862676] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   66.862682] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   66.862704] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000f13d9db0
[   66.862739] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   66.862742] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   66.862744] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   66.862752] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   66.862754] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   66.862757] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   66.862770] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   66.862772] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   66.862775] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   66.862784] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[   66.862790] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
000021543f9b: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[   66.862795] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[   66.862798] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[   66.862800] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[   66.862802] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[   66.862955] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[   66.863273] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000244de059) mode(1)
[   66.878956] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[   66.879679] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[   66.880421] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[   66.881016] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[   66.884297] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[   66.886291] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[   66.886886] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[   66.886890] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[   66.887493] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   66.887497] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[   66.888100] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   66.888104] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[   66.888409] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   66.889011] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[   66.889614] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[   66.890217] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[   66.891933] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[   66.891943] [drm:dal_gpio_open_ex] dal_gpio_open_ex():64
[   66.891950] [drm:dal_ddc_open] dal_ddc_open():569
[   66.891954] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:5
[   66.892589] [drm:dal_gpio_open_ex] dal_gpio_open_ex():64
[   66.892596] [drm:dal_ddc_open] dal_ddc_open():569
[   66.892602] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] DP AUX transf=
er fail:5
[   66.894078] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 00 00 =
80 02
[   66.894088] amdgpu 0000:72:00.0: [drm:dp_parse_link_loss_status] dp_par=
se_link_loss_status: Link Status changed.
[   66.894388] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[   66.895099] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 01
[   66.895104] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] Status:=20
[   66.895113] amdgpu 0000:72:00.0: [drm:handle_hpd_rx_irq] queue work to =
handle hpd_rx offload work
[   66.895412] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[   66.895728] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[   66.900414] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[   66.930375] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[   66.933708] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[   66.950891] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[   66.952924] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[   66.969466] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[   66.969775] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   66.988311] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[   66.988324] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[   66.988341] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[   66.988824] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[   66.989124] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[   66.989129] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[   66.989135] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[   66.990112] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   66.990116] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   66.990119] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[   66.990122] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[   66.990125] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   66.990153] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[   66.991721] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[   66.991732] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[   66.991736] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[   66.991740] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   66.991744] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[   66.991746] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[   66.991749] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   66.991753] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[   66.991755] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[   66.991758] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   66.991761] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   66.991764] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   66.991767] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   66.991770] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   66.991769] amdgpu 0000:72:00.0: [drm:dp_parse_link_loss_status] dp_par=
se_link_loss_status: Link Status changed.
[   66.991773] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[   66.991777] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[   66.991780] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[   66.991783] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[   66.991786] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   66.991789] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[   66.991792] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[   66.991795] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   66.991798] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[   66.991801] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[   66.991804] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   66.991807] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[   66.991810] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[   66.991813] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   66.992381] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 01
[   66.992864] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[   66.993227] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[   66.997189] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   66.997194] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   66.997197] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[   66.997202] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[   66.997206] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   66.997731] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[   66.997745] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[   67.013451] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[   67.013458] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[   67.013524] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   67.013529] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   67.013532] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   67.013535] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D000000008559adfc type=3D1 sink_signal=3D32 sink_=
count=3D0 edid_name=3DDELL U3225QE mst_capable=3D0 mst_alloc_streams=3D0
[   67.013538] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   67.013541] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   67.013544] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   67.013547] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   67.013550] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   67.013554] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[   67.013578] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[   67.013622] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[   67.013624] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[   67.013626] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[   67.013628] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[   67.013629] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[   67.013631] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[   67.013633] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[   67.013635] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[   67.013636] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[   67.013638] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[   67.013640] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[   67.013642] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[   67.013644] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[   67.013646] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[   67.016135] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   67.016185] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.016188] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.016190] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.016195] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.016197] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.016199] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.016201] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.016203] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.016205] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.016221] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   67.016223] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   67.016226] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   67.016228] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   67.016231] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[   67.016233] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   67.016238] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[   67.066857] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[   67.066866] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[   67.066871] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[   67.066880] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[   67.097026] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[   67.097040] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[   67.097045] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[   67.097050] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[   67.097054] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[   67.097058] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[   67.097296] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   67.097304] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   67.097311] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   67.097317] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   67.097323] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   67.097329] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   67.097339] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[   67.097346] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[   67.097365] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[   67.097412] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.097434] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.097557] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.097571] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   67.097575] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.097681] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.097695] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   67.097698] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.097805] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.097820] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   67.097824] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.097921] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.097933] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.098020] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098030] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.098101] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098111] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.098183] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098192] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.098263] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098273] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.098344] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098353] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.098424] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098434] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.098504] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098514] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.098590] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098602] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   67.098678] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098690] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   67.098766] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098777] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[   67.098845] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098853] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.098921] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.098929] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099007] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099018] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099081] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099087] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099154] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099160] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099219] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099226] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099293] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099300] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099367] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099374] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099440] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099447] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099513] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099520] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099587] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099594] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.099672] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099683] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[   67.099759] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099770] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[   67.099846] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099857] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[   67.099933] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.099944] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   67.100020] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100031] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   67.100106] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100117] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[   67.100193] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100204] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[   67.100265] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100271] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   67.100327] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100333] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   67.100391] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100398] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   67.100477] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100488] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   67.100564] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100575] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   67.100650] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100661] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   67.100737] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100748] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   67.100811] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100818] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[   67.100873] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100879] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   67.100935] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.100941] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   67.101012] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.101023] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   67.101083] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.101089] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   67.101145] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.101151] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   67.101206] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.101213] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   67.101283] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.101294] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[   67.101359] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[   67.101362] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[   67.101367] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   67.101370] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   67.101374] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[   67.101378] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   67.101381] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   67.101385] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   67.101388] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   67.101392] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   67.101396] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   67.101399] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   67.101403] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   67.101406] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[   67.101410] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[   67.101413] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[   67.101417] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   67.101421] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   67.101424] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[   67.101428] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   67.101431] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   67.101435] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[   67.101438] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   67.101442] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   67.101446] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[   67.101449] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   67.101453] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   67.101456] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[   67.101460] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[   67.101463] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[   67.101467] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   67.101471] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   67.101474] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[   67.101478] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[   67.101481] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   67.101485] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   67.101489] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[   67.101492] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[   67.101496] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[   67.101499] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[   67.101503] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[   67.101507] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[   67.101510] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[   67.101514] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[   67.101517] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[   67.101521] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[   67.101524] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   67.101528] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   67.101531] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[   67.101535] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[   67.101539] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[   67.101542] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[   67.101545] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[   67.101548] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[   67.101551] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[   67.101554] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[   67.101557] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[   67.101560] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[   67.101564] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[   67.101567] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[   67.101570] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[   67.101573] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[   67.101576] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[   67.101579] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[   67.101582] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[   67.101587] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[   67.101592] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[   67.101595] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[   67.101600] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[   67.101650] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   67.101698] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.101703] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.101705] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.101711] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.101713] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.101716] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.101718] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.101721] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.101723] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.101743] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   67.101747] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   67.101750] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   67.101753] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   67.101755] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   67.101758] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   67.130545] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[   67.130556] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[   67.130562] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[   67.148332] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[   67.148342] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[   67.148354] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[   67.148359] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[   67.148364] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[   67.148367] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[   67.148370] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[   67.148374] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[   67.148377] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[   67.148554] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   67.148559] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   67.148564] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   67.148569] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   67.148573] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   67.148578] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   67.148585] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[   67.148590] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[   67.148593] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[   67.148628] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.148643] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.148740] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.148750] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   67.148753] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.148832] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.148842] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   67.148844] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.148923] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.148934] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   67.148936] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.149010] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149019] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.149090] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149100] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.149171] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149180] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.149250] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149259] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.149330] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149339] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.149410] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149419] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.149489] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149498] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.149568] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149577] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   67.149653] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149664] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   67.149741] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149752] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   67.149828] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149839] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[   67.149905] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149913] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.149981] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.149988] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150065] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150076] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150139] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150145] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150202] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150209] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150267] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150274] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150341] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150348] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150414] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150421] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150488] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150495] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150561] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150568] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150625] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150632] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   67.150711] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150721] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[   67.150796] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150807] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[   67.150883] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150894] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[   67.150968] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.150979] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   67.151054] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151065] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   67.151139] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151150] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[   67.151225] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151236] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[   67.151296] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151302] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   67.151356] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151362] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   67.151419] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151425] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   67.151495] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151506] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   67.151580] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151591] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   67.151666] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151677] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   67.151751] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151762] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   67.151823] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151829] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[   67.151883] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151889] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   67.151944] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.151950] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   67.152020] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.152031] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   67.152090] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.152096] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   67.152150] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.152156] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   67.152211] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.152216] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   67.152286] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   67.152297] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[   67.152361] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[   67.152364] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[   67.152368] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   67.152372] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   67.152376] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[   67.152379] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   67.152383] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   67.152387] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   67.152390] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   67.152394] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   67.152397] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   67.152401] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   67.152404] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   67.152408] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[   67.152412] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[   67.152415] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[   67.152419] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   67.152422] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   67.152426] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[   67.152429] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   67.152433] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   67.152436] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[   67.152440] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   67.152444] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   67.152447] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[   67.152451] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   67.152454] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   67.152458] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[   67.152461] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[   67.152465] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[   67.152469] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   67.152472] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   67.152476] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[   67.152479] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[   67.152483] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   67.152487] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   67.152490] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[   67.152494] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[   67.152497] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[   67.152501] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[   67.152504] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[   67.152508] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[   67.152512] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[   67.152515] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[   67.152519] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[   67.152522] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[   67.152526] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   67.152529] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   67.152533] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[   67.152537] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[   67.180474] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[   67.180491] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[   67.180496] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[   67.180501] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[   67.180505] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[   67.180509] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[   67.180513] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[   67.180517] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[   67.180523] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[   67.180527] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[   67.180531] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[   67.180535] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[   67.180539] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[   67.180543] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[   67.180547] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[   67.180555] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[   67.180567] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[   67.180572] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[   67.180578] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[   67.180642] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   67.180724] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.180730] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.180733] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.180740] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.180744] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.180747] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.180750] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.180754] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.180757] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   67.180781] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   67.180786] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   67.180790] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   67.180794] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   67.180797] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   67.180802] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   67.213796] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[   69.047614] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[   69.047628] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[   72.076120] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[   72.076136] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[   72.076143] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[   72.076148] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[   72.082132] PM: resume devices took 6.320 seconds
[   72.082470] OOM killer enabled.
[   72.082473] Restarting tasks: Starting
[   72.082758] Restarting tasks: Done
[   72.082768] efivarfs: resyncing variable state
[   72.082781] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   72.083090] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   72.085902] efivarfs: finished resyncing variable state
[   72.095283] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   72.095347] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.095351] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.095353] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.095357] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.095359] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.095362] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.095364] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.095366] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.095368] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.095386] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   72.095389] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   72.095392] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   72.095395] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   72.095398] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   72.095400] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   72.097105] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   72.105081] PM: suspend exit
[   72.147585] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   72.147665] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.147671] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.147675] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.147681] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.147685] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.147689] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.147693] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.147697] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.147701] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   72.147723] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   72.147729] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   72.147734] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   72.147738] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   72.147743] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   72.147747] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   72.180864] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   79.753722] PM: suspend entry (deep)
[   79.771233] Filesystems sync: 0.017 seconds
[   79.776784] Freezing user space processes
[   79.777942] Freezing user space processes completed (elapsed 0.001 seco=
nds)
[   79.777945] OOM killer disabled.
[   79.777946] Freezing remaining freezable tasks
[   79.779045] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[   79.779063] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[   79.782464] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   79.794041] queueing ieee80211 work while going to suspend
[   79.814331] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[   79.814345] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[   79.817896] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[   79.817903] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x0000000089c0a9c6
[   79.817910] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   79.818037] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[   79.818061] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[   79.818121] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   79.818129] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   79.818131] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[   79.818135] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[   79.818138] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   79.818146] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   79.818152] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[   79.827327] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[   79.827543] ata2.00: Entering standby power mode
[   79.830845] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[   79.830858] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[   79.830861] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[   79.830871] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   79.847514] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[   79.847528] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[   79.847577] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[   79.888943] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   79.889374] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   79.907686] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   79.918062] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   79.918080] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   79.918784] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[   79.919547] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[   79.919742] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[   79.919749] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(000000007525cc55) mode(1)
[   79.919758] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   79.919762] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   79.919764] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   79.920821] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[   79.920832] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   79.920838] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[   79.920841] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   79.920844] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   79.920851] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[   79.920910] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[   79.927697] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   79.937382] clocksource: Watchdog remote CPU 10 read timed out
[   81.174161] PM: suspend devices took 1.390 seconds
[   81.376304] thunderbolt 0000:71:00.0: suspending...
[   81.376309] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[   81.377004] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[   81.377507] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[   81.377568] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[   81.377962] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[   81.378448] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[   81.378845] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[   81.378848] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[   81.379070] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   81.379194] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   81.379243] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[   81.379371] thunderbolt 0000:71:00.0: 0: suspending switch
[   81.379372] thunderbolt 0000:71:00.0: 1: suspending switch
[   81.379374] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[   81.380017] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[   81.381242] thunderbolt 0000:71:00.0: suspend finished
[   81.381244] thunderbolt 0000:71:00.0: stopping RX ring 0
[   81.381248] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[   81.381264] thunderbolt 0000:71:00.0: stopping TX ring 0
[   81.381268] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[   81.381279] thunderbolt 0000:71:00.0: control channel stopped
[   81.567998] ACPI: PM: Preparing to enter system sleep state S3
[   81.878937] ACPI: PM: Saving platform NVS memory
[   81.879403] Disabling non-boot CPUs ...
[   81.881405] smpboot: CPU 15 is now offline
[   81.883522] smpboot: CPU 14 is now offline
[   81.885556] smpboot: CPU 13 is now offline
[   81.887611] smpboot: CPU 12 is now offline
[   81.889493] smpboot: CPU 11 is now offline
[   81.891316] smpboot: CPU 10 is now offline
[   81.893103] smpboot: CPU 9 is now offline
[   81.895068] smpboot: CPU 8 is now offline
[   81.895425] Spectre V2 : Update user space SMT mitigation: STIBP off
[   81.896938] smpboot: CPU 7 is now offline
[   81.899047] smpboot: CPU 6 is now offline
[   81.900870] smpboot: CPU 5 is now offline
[   81.902851] smpboot: CPU 4 is now offline
[   81.904693] smpboot: CPU 3 is now offline
[   81.906572] smpboot: CPU 2 is now offline
[   81.908824] smpboot: CPU 1 is now offline
[   81.909767] ACPI: PM: Low-level resume complete
[   81.909796] ACPI: PM: Restoring platform NVS memory
[   81.915507] AMD-Vi: Virtual APIC enabled
[   81.989219] AMD-Vi: Virtual APIC enabled
[   81.989266] LVT offset 0 assigned for vector 0x400
[   81.989843] Enabling non-boot CPUs ...
[   81.989880] smpboot: Booting Node 0 Processor 1 APIC 0x2
[   81.992625] CPU1 is up
[   81.992645] smpboot: Booting Node 0 Processor 2 APIC 0x4
[   81.995338] CPU2 is up
[   81.995355] smpboot: Booting Node 0 Processor 3 APIC 0x6
[   81.998044] CPU3 is up
[   81.998061] smpboot: Booting Node 0 Processor 4 APIC 0x8
[   82.000843] CPU4 is up
[   82.000860] smpboot: Booting Node 0 Processor 5 APIC 0xa
[   82.003558] CPU5 is up
[   82.003578] smpboot: Booting Node 0 Processor 6 APIC 0xc
[   82.006400] CPU6 is up
[   82.006418] smpboot: Booting Node 0 Processor 7 APIC 0xe
[   82.008621] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[   82.009300] CPU7 is up
[   82.009317] smpboot: Booting Node 0 Processor 8 APIC 0x1
[   82.012115] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[   82.012146] CPU8 is up
[   82.012169] smpboot: Booting Node 0 Processor 9 APIC 0x3
[   82.014298] Spurious APIC interrupt (vector 0xFF) on CPU#9, should neve=
r happen.
[   82.015029] CPU9 is up
[   82.015047] smpboot: Booting Node 0 Processor 10 APIC 0x5
[   82.017177] Spurious APIC interrupt (vector 0xFF) on CPU#10, should nev=
er happen.
[   82.017829] CPU10 is up
[   82.017846] smpboot: Booting Node 0 Processor 11 APIC 0x7
[   82.019980] Spurious APIC interrupt (vector 0xFF) on CPU#11, should nev=
er happen.
[   82.020615] CPU11 is up
[   82.020632] smpboot: Booting Node 0 Processor 12 APIC 0x9
[   82.022763] Spurious APIC interrupt (vector 0xFF) on CPU#12, should nev=
er happen.
[   82.023525] CPU12 is up
[   82.023541] smpboot: Booting Node 0 Processor 13 APIC 0xb
[   82.025672] Spurious APIC interrupt (vector 0xFF) on CPU#13, should nev=
er happen.
[   82.026312] CPU13 is up
[   82.026331] smpboot: Booting Node 0 Processor 14 APIC 0xd
[   82.028463] Spurious APIC interrupt (vector 0xFF) on CPU#14, should nev=
er happen.
[   82.029114] CPU14 is up
[   82.029130] smpboot: Booting Node 0 Processor 15 APIC 0xf
[   82.031267] Spurious APIC interrupt (vector 0xFF) on CPU#15, should nev=
er happen.
[   82.031944] CPU15 is up
[   82.034353] ACPI: PM: Waking up from system sleep state S3
[   82.487245] thunderbolt 0000:71:00.0: control channel starting...
[   82.487249] thunderbolt 0000:71:00.0: starting TX ring 0
[   82.487257] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[   82.487260] thunderbolt 0000:71:00.0: starting RX ring 0
[   82.487266] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[   82.487274] thunderbolt 0000:71:00.0: resuming...
[   82.487276] thunderbolt 0000:71:00.0: 0: resuming switch
[   82.487277] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[   82.487372] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[   82.488288] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[   82.488398] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   82.489250] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   82.489256] thunderbolt 0000:71:00.0: 0: disabling wakeup
[   82.491771] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[   82.491851] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[   82.491931] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[   82.492094] thunderbolt 0000:71:00.0: 1: resuming switch
[   82.492196] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[   82.492391] thunderbolt 0000:71:00.0: 1: link: USB4
[   82.492394] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[   82.492625] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[   82.492678] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[   82.492737] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[   82.492740] thunderbolt 0000:71:00.0: 1: disabling wakeup
[   82.495526] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[   82.495645] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[   82.495651] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[   82.495973] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[   82.496538] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[   82.496962] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[   82.497219] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[   82.498678] thunderbolt 0000:71:00.0: 0:2: total credits changed 174 ->=
 174
[   82.498861] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[   82.498891] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[   82.498933] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[   82.501050] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[   82.501053] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[   82.501056] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[   82.501135] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x3ffd600=
0
[   82.501138] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x0000938=
d
[   82.501140] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[   82.501489] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x9=
38d3ffd
[   82.502364] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[   82.503301] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[   82.503304] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[   82.503438] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[   82.503566] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[   82.504073] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[   82.504487] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[   82.504643] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[   82.504645] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[   82.504648] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   82.504650] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[   82.504653] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[   82.504655] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.504856] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   82.504859] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[   82.504861] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[   82.504864] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.504866] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.504868] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.504928] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[   82.504931] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[   82.505047] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[   82.505050] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[   82.505052] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[   82.505055] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[   82.505057] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[   82.505059] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   82.505271] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   82.505274] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[   82.505276] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   82.505278] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.505281] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.505283] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.505379] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[   82.505554] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[   82.505557] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[   82.505690] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[   82.505957] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[   82.506109] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[   82.506112] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[   82.506115] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[   82.506117] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[   82.506120] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[   82.506122] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.506317] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   82.506319] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[   82.506322] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[   82.506324] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.506327] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.506329] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.506387] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[   82.506390] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[   82.506497] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[   82.506499] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[   82.506502] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[   82.506504] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[   82.506507] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[   82.506509] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.506717] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   82.506719] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[   82.506722] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[   82.506724] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.506726] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.506729] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.506828] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[   82.506978] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[   82.607983] thunderbolt 0000:71:00.0: resume finished
[   82.608039] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[   82.608066] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[   82.608187] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[   82.608192] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[   82.608305] thunderbolt 0000:71:00.0: 0:10: DP IN available
[   82.608393] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[   82.608899] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[   82.608902] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[   82.609426] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[   82.609859] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[   82.610104] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   82.610163] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[   82.610304] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   82.610358] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[   82.610417] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[   82.610428] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[   82.610801] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[   82.610805] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[   82.610980] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[   82.610984] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[   82.611201] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[   82.611204] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[   82.611207] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[   82.611210] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[   82.611213] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[   82.611216] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   82.611423] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   82.611426] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[   82.611428] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[   82.611431] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.611434] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[   82.611436] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.611498] thunderbolt 0000:71:00.0: Video path activation complete
[   82.611500] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[   82.611682] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[   82.611684] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[   82.611687] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[   82.611689] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[   82.611692] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/1=
 Shared Buffer (In/Eg): 0/0
[   82.611694] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   82.611895] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[   82.611897] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[   82.611900] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[   82.611903] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.611905] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.611907] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.611970] thunderbolt 0000:71:00.0: AUX TX path activation complete
[   82.611972] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[   82.612084] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[   82.612086] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[   82.612089] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[   82.612092] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[   82.612094] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[   82.612096] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[   82.612313] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[   82.612314] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[   82.612316] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[   82.612318] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[   82.612319] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[   82.612321] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[   82.612411] thunderbolt 0000:71:00.0: AUX RX path activation complete
[   82.612798] thunderbolt 0000:71:00.0: 0:11: DP IN available
[   82.612852] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[   82.612854] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[   82.612859] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[   82.638062] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   82.723017] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   82.802986] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   82.806336] pci 0000:00:00.0: enhanced atomics disabled
[   82.807618] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[   82.807890] nvme nvme0: D3 entry latency set to 10 seconds
[   82.808060] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[   82.808102] amdgpu 0000:72:00.0: PSP is resuming...
[   82.812783] nvme nvme0: 16/0/0 default/read/poll queues
[   82.832146] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[   82.892786] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   82.972789] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   83.053123] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   83.129933] ata1: SATA link down (SStatus 0 SControl 300)
[   83.129987] ata3: SATA link down (SStatus 0 SControl 300)
[   83.130431] ata4: SATA link down (SStatus 0 SControl 300)
[   83.133016] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   83.213117] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   83.287684] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[   83.292850] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   83.294157] sd 1:0:0:0: [sda] Starting disk
[   83.300632] ata2.00: configured for UDMA/133
[   83.372794] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   83.452718] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   83.460091] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[   83.468267] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[   83.468270] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[   83.468273] amdgpu 0000:72:00.0: SMU is resuming...
[   83.495086] amdgpu 0000:72:00.0: SMU is resumed successfully!
[   83.502768] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[   83.502793] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[   83.503721] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[   83.503731] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[   83.503737] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[   83.504368] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[   83.505054] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[   83.505058] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[   83.505060] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[   83.505661] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 02
[   83.506139] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[   83.506156] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.506162] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.506167] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[   83.506174] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.506177] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.506181] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[   83.506185] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.506189] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.506192] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[   83.518805] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[   83.518814] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[   83.518819] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[   83.519455] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[   83.520146] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[   83.520150] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[   83.520152] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[   83.520764] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[   83.521366] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.522582] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.523801] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.525019] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.526227] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.527445] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.528663] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.529882] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.531099] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.532317] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.532907] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[   83.533535] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.534747] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.535951] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.537156] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.538360] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.539565] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.540770] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.541975] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.543179] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.544384] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.545589] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.546793] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.547998] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.549203] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.550408] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.551612] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.552817] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.554022] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.555227] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.556431] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.557636] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.558840] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[   83.558844] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[   83.558848] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[   83.559481] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[   83.560207] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[   83.560800] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[   83.598883] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[   83.598912] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[   83.599117] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[   83.599122] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[   83.599324] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[   83.599618] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[   83.599661] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[   83.599762] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[   83.599913] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[   83.599916] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/18720 Mb/s
[   83.600352] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[   83.600506] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[   83.600885] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[   83.600890] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[   83.600892] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[   83.600953] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[   83.600959] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[   83.600962] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[   83.601691] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[   83.602284] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[   83.602880] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[   83.602884] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[   83.603482] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[   83.604210] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[   83.604842] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[   83.605438] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[   83.606297] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[   83.606302] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[   83.606305] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[   83.606309] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[   83.606904] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[   83.607501] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[   83.608107] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[   83.608702] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[   83.609291] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[   83.609883] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[   83.610480] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[   83.611076] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[   83.611673] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[   83.612269] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[   83.612581] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[   83.612586] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[   83.612923] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[   83.613518] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[   83.613521] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[   83.644736] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   83.644745] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   83.644751] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   83.644757] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   83.644763] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   83.644769] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   83.644782] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[   83.644787] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[   83.645383] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[   83.646014] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[   83.646603] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[   83.646606] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[   83.646610] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[   83.646613] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[   83.646616] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[   83.646621] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[   83.646624] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000055ef9b7 is now Connected prev_sink=3D000000008=
559adfc edid same=3D1
[   83.648301] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   83.648305] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   83.651518] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[   83.676976] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[   83.677571] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   83.677574] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[   83.678173] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   83.678178] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[   83.678488] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   83.679097] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[   83.679702] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[   83.680305] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[   83.683195] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[   83.683504] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[   83.683824] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[   83.684144] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[   83.688820] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[   83.718763] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[   83.722091] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[   83.739305] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[   83.741358] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[   83.757924] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[   83.758247] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   83.778523] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[   83.778536] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[   83.780622] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[   83.781221] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   83.781228] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   83.781688] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D1
[   83.781696] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000055ef9b7
[   83.781708] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   83.781716] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   83.781722] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   83.781728] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   83.781734] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   83.781740] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   83.782354] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[   83.782361] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   83.782367] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   83.782372] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   83.782378] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   83.782383] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   83.782389] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   83.782396] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[   83.782401] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[   83.782406] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[   83.782410] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[   83.782430] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.782444] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.782448] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.782454] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.782459] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[   83.782481] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.782494] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.782498] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.782503] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.782507] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[   83.782519] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.782532] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.782538] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.782542] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.782545] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[   83.782556] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.782567] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[   83.782570] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[   83.782573] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[   83.782577] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[   83.782682] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   83.782705] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   83.782908] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   83.782917] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   83.782965] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000aac3bd4f
[   83.783003] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.783006] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.783009] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.783020] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.783023] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.783025] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.783028] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.783030] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.783032] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.783042] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[   83.783048] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
000021543f9b: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[   83.783053] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[   83.783056] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[   83.783058] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[   83.783060] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[   83.783200] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[   83.783219] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[   83.783226] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[   83.783231] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[   83.783235] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[   83.783272] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[   83.783277] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[   83.783299] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[   83.783302] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[   83.783323] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[   83.783326] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[   83.783347] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[   83.783350] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[   83.783787] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[   83.783792] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[   83.783798] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[   83.784402] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[   83.784406] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[   83.809071] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000ea4440d3) mode(1)
[   83.824739] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[   83.825461] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[   83.826202] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[   83.826800] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[   83.830075] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[   83.832088] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[   83.832690] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[   83.832694] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[   83.833297] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   83.833301] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[   83.833904] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[   83.833907] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[   83.834212] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   83.834825] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[   83.835426] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[   83.836029] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[   83.838915] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[   83.839231] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[   83.839546] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[   83.839862] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[   83.844546] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[   83.874516] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[   83.877841] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[   83.895056] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[   83.897128] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[   83.913739] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[   83.914063] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[   83.928530] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[   83.928543] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[   83.928559] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[   83.929042] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[   83.929342] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[   83.929347] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[   83.929353] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[   83.930332] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   83.930338] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[   83.930344] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   83.930347] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[   83.930350] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[   83.930353] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   83.930381] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[   83.931961] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[   83.931969] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[   83.931974] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[   83.931977] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.931981] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[   83.931984] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[   83.931987] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.931990] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[   83.931993] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[   83.931996] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.931999] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   83.932002] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   83.932005] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.932008] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   83.932011] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[   83.932014] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[   83.932017] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[   83.932020] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[   83.932023] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.932026] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[   83.932029] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[   83.932032] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.932035] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[   83.932038] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[   83.932042] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.932044] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[   83.932047] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[   83.932050] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.944599] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[   83.944614] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[   83.944619] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[   83.944625] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[   83.944629] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[   83.945158] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[   83.945173] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[   83.959216] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[   83.959221] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[   83.959252] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.959257] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.959260] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.959263] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D00000000055ef9b7 type=3D1 sink_signal=3D32 sink_=
count=3D0 edid_name=3DDELL U3225QE mst_capable=3D0 mst_alloc_streams=3D0
[   83.959266] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.959269] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.959272] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.959275] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.959278] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[   83.959281] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[   83.959297] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[   83.959324] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[   83.959326] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[   83.959328] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[   83.959329] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[   83.959331] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[   83.959332] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[   83.959334] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[   83.959335] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[   83.959337] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[   83.959338] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[   83.959340] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[   83.959342] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[   83.959343] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[   83.959345] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[   83.961692] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   83.961770] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.961774] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.961777] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.961784] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.961787] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.961790] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.961793] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.961796] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.961800] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   83.961821] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   83.961826] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   83.961830] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   83.961833] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   83.961837] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[   83.961841] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   83.961849] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[   84.012964] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[   84.012973] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[   84.012977] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[   84.012985] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[   84.043099] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[   84.043113] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[   84.043118] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[   84.043123] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[   84.043127] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[   84.043131] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[   84.043369] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   84.043377] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   84.043383] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   84.043390] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   84.043396] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   84.043402] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   84.043412] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[   84.043419] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[   84.043423] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[   84.043468] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.043490] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.043609] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.043624] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.043628] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.043733] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.043747] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.043751] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.043858] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.043873] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.043877] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.043976] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.043988] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.043992] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.044090] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044103] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.044106] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.044200] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044209] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.044211] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.044286] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044295] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.044365] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044374] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.044443] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044451] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.044521] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044530] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.044599] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044607] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.044682] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044693] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   84.044768] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044778] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   84.044854] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044864] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[   84.044931] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.044938] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045004] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045012] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045087] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045098] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045159] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045165] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045221] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045227] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045284] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045291] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045349] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045356] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045422] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045429] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045485] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045492] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045550] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045556] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045622] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045629] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.045698] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045709] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[   84.045782] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045793] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[   84.045868] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045879] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[   84.045957] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.045968] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   84.046041] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046052] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   84.046125] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046136] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[   84.046210] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046221] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[   84.046280] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046286] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   84.046340] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046346] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   84.046402] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046409] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   84.046478] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046488] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   84.046561] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046572] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   84.046645] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046656] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   84.046730] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046740] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   84.046801] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046807] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[   84.046862] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046867] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   84.046922] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.046927] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   84.046996] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.047007] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   84.047065] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.047070] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   84.047124] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.047130] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   84.047184] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.047190] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   84.047258] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.047269] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[   84.047332] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[   84.047335] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[   84.047339] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   84.047343] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   84.047346] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[   84.047350] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   84.047353] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   84.047357] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   84.047360] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   84.047363] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   84.047367] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   84.047370] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   84.047374] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   84.047377] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[   84.047381] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[   84.047384] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[   84.047388] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   84.047391] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   84.047394] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[   84.047398] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   84.047401] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   84.047405] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[   84.047408] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   84.047412] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   84.047415] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[   84.047418] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   84.047422] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   84.047425] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[   84.047429] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[   84.047432] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[   84.047436] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   84.047439] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   84.047443] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[   84.047446] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[   84.047450] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   84.047453] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   84.047456] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[   84.047460] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[   84.047463] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[   84.047467] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[   84.047470] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[   84.047474] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[   84.047477] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[   84.047480] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[   84.047484] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[   84.047487] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[   84.047491] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   84.047494] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   84.047498] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[   84.047501] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[   84.047504] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[   84.047508] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[   84.047510] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[   84.047513] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[   84.047516] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[   84.047519] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[   84.047522] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[   84.047525] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[   84.047528] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[   84.047531] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[   84.047534] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[   84.047537] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[   84.047540] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[   84.047543] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[   84.047546] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[   84.047550] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[   84.047555] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[   84.047558] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[   84.047562] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[   84.047606] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   84.047664] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.047668] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.047671] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.047676] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.047678] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.047681] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.047683] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.047685] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.047688] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.047707] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   84.047710] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   84.047713] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   84.047716] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   84.047719] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   84.047722] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   84.076167] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[   84.076178] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[   84.076183] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[   84.094257] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[   84.094269] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[   84.094280] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[   84.126241] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[   84.126255] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[   84.126260] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[   84.126265] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[   84.126269] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[   84.126273] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[   84.126509] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[   84.126517] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[   84.126523] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[   84.126529] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[   84.126535] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[   84.126541] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[   84.126551] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[   84.126558] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[   84.126562] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[   84.126608] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.126629] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.126748] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.126763] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.126767] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.126872] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.126886] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.126890] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.126977] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.126988] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.126990] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.127066] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127075] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.127077] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.127152] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127160] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.127163] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.127238] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127246] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[   84.127249] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.127324] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127333] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.127403] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127412] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.127482] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127491] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.127560] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127569] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.127638] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127656] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[   84.127731] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127742] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   84.127824] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127835] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[   84.127910] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127920] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[   84.127986] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.127994] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128060] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128068] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128144] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128154] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128216] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128222] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128278] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128284] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128341] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128348] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128406] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128413] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128479] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128485] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128543] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128550] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128616] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128623] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128680] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128687] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[   84.128756] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128766] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[   84.128840] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128851] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[   84.128925] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.128935] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[   84.129009] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129019] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   84.129100] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129111] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[   84.129184] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129195] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[   84.129269] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129280] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[   84.129339] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129345] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   84.129400] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129406] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   84.129462] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129468] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[   84.129537] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129547] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   84.129621] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129631] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[   84.129705] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129715] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   84.129789] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129799] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[   84.129860] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129866] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[   84.129921] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129927] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   84.129981] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.129987] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[   84.130056] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.130066] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   84.130125] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.130131] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   84.130185] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.130190] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   84.130244] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.130250] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[   84.130319] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[   84.130330] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[   84.130392] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[   84.130396] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[   84.130400] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   84.130403] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[   84.130407] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[   84.130410] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   84.130414] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   84.130418] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   84.130421] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   84.130424] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[   84.130428] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[   84.130431] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   84.130435] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[   84.130438] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[   84.130442] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[   84.130445] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[   84.130449] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   84.130452] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[   84.130456] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[   84.130459] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   84.130463] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[   84.130466] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[   84.130469] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   84.130473] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[   84.130476] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[   84.130480] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   84.130483] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[   84.130487] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[   84.130490] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[   84.130493] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[   84.130497] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   84.130500] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[   84.130504] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[   84.130507] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[   84.130511] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   84.130514] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[   84.130518] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[   84.130521] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[   84.130525] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[   84.130528] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[   84.130532] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[   84.130535] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[   84.130539] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[   84.130542] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[   84.130546] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[   84.130549] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[   84.130552] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   84.130556] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[   84.130559] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[   84.130563] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[   84.130566] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[   84.130569] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[   84.130572] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[   84.130575] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[   84.130578] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[   84.130581] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[   84.130584] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[   84.130586] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[   84.130591] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[   84.130593] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[   84.130596] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[   84.130599] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[   84.130602] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[   84.130605] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[   84.130608] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[   84.130612] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[   84.130617] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[   84.130620] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[   84.130624] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[   84.130666] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   84.130712] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.130716] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.130718] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.130723] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.130726] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.130728] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.130730] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.130733] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.130735] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   84.130754] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   84.130758] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   84.130761] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   84.130764] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   84.130766] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   84.130769] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   84.159570] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[   85.125221] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[   85.126056] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 01
[   86.007918] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[   86.007931] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[   89.136010] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[   89.136036] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[   89.136046] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[   89.136053] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[   89.141618] PM: resume devices took 6.340 seconds
[   89.142037] OOM killer enabled.
[   89.142039] Restarting tasks: Starting
[   89.142320] Restarting tasks: Done
[   89.142331] efivarfs: resyncing variable state
[   89.142478] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   89.142649] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[   89.145365] efivarfs: finished resyncing variable state
[   89.163834] PM: suspend exit
[   89.193010] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   89.193095] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.193102] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.193106] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.193112] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.193116] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.193120] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.193124] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.193128] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.193132] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.193155] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   89.193161] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   89.193166] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   89.193171] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   89.193176] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   89.193181] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   89.217664] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[   89.217689] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[   89.217708] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[   89.217725] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[   89.217743] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[   89.217760] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[   89.217778] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[   89.217795] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[   89.217813] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[   89.217830] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[   89.217848] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[   89.218187] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[   89.226308] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   89.258019] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[   89.258337] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[   89.258475] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x1289b8000 size 0x2000
[   89.258506] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x1289ba000 size 0x2000
[   89.258527] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x1289bc000 size 0x2000
[   89.258546] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x1289be000 size 0x2000
[   89.258565] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[   89.258584] amdxdna 0000:73:00.1: [drm:amdxdna_pm_resume [amdxdna]] Res=
ume done ret 0
[   89.276544] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[   89.276635] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.276641] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.276646] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.276653] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.276657] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.276661] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.276665] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.276668] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.276672] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[   89.276696] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[   89.276702] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[   89.276706] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[   89.276711] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[   89.276715] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   89.276720] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[   89.310053] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[   95.509062] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware=
 suspended
[   95.567831] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 400, H clock 800
[   95.587856] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Su=
spend done ret 0
[  101.172542] PM: suspend entry (deep)
[  101.190703] Filesystems sync: 0.018 seconds
[  101.196934] Freezing user space processes
[  101.198187] Freezing user space processes completed (elapsed 0.001 seco=
nds)
[  101.198191] OOM killer disabled.
[  101.198192] Freezing remaining freezable tasks
[  101.199331] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[  101.199363] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[  101.201162] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  101.210766] queueing ieee80211 work while going to suspend
[  101.243999] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[  101.244016] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[  101.247697] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[  101.247715] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x000000008eb5977d
[  101.247734] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  101.247873] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[  101.247906] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[  101.247972] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  101.247977] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  101.247981] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  101.247985] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  101.247990] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  101.248000] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  101.248008] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[  101.260259] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[  101.260272] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  101.260276] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[  101.260287] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  101.276926] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[  101.276939] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[  101.276974] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  101.288156] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[  101.288544] ata2.00: Entering standby power mode
[  101.299674] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  101.300049] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  101.317953] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  101.337960] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  101.348519] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  101.348539] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  101.349246] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[  101.349848] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[  101.349874] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[  101.349883] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(00000000e12be9d1) mode(1)
[  101.349893] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  101.349898] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  101.349901] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  101.350490] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  101.350501] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  101.350507] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[  101.350510] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  101.350514] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  101.350521] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  101.350581] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[  102.989799] PM: suspend devices took 1.790 seconds
[  103.212663] thunderbolt 0000:71:00.0: suspending...
[  103.212667] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[  103.213229] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[  103.213650] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[  103.213708] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[  103.214130] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[  103.214640] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[  103.215046] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[  103.215051] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  103.215280] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  103.215410] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  103.215464] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[  103.215598] thunderbolt 0000:71:00.0: 0: suspending switch
[  103.215601] thunderbolt 0000:71:00.0: 1: suspending switch
[  103.215604] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[  103.216248] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[  103.217502] thunderbolt 0000:71:00.0: suspend finished
[  103.217504] thunderbolt 0000:71:00.0: stopping RX ring 0
[  103.217510] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[  103.217526] thunderbolt 0000:71:00.0: stopping TX ring 0
[  103.217531] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[  103.217545] thunderbolt 0000:71:00.0: control channel stopped
[  103.287790] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  103.426946] ACPI: PM: Preparing to enter system sleep state S3
[  103.737379] ACPI: PM: Saving platform NVS memory
[  103.737812] Disabling non-boot CPUs ...
[  103.739671] smpboot: CPU 15 is now offline
[  103.741820] smpboot: CPU 14 is now offline
[  103.743682] smpboot: CPU 13 is now offline
[  103.745461] smpboot: CPU 12 is now offline
[  103.747198] smpboot: CPU 11 is now offline
[  103.748994] smpboot: CPU 10 is now offline
[  103.750742] smpboot: CPU 9 is now offline
[  103.752539] smpboot: CPU 8 is now offline
[  103.752774] Spectre V2 : Update user space SMT mitigation: STIBP off
[  103.754298] smpboot: CPU 7 is now offline
[  103.756020] smpboot: CPU 6 is now offline
[  103.757817] smpboot: CPU 5 is now offline
[  103.759562] smpboot: CPU 4 is now offline
[  103.761302] smpboot: CPU 3 is now offline
[  103.763745] smpboot: CPU 2 is now offline
[  103.765468] smpboot: CPU 1 is now offline
[  103.766278] ACPI: PM: Low-level resume complete
[  103.766308] ACPI: PM: Restoring platform NVS memory
[  103.844256] AMD-Vi: Virtual APIC enabled
[  103.946592] AMD-Vi: Virtual APIC enabled
[  103.946639] LVT offset 0 assigned for vector 0x400
[  103.947209] Enabling non-boot CPUs ...
[  103.947247] smpboot: Booting Node 0 Processor 1 APIC 0x2
[  103.950508] CPU1 is up
[  103.950528] smpboot: Booting Node 0 Processor 2 APIC 0x4
[  103.953228] CPU2 is up
[  103.953246] smpboot: Booting Node 0 Processor 3 APIC 0x6
[  103.955934] CPU3 is up
[  103.955951] smpboot: Booting Node 0 Processor 4 APIC 0x8
[  103.958649] CPU4 is up
[  103.958666] smpboot: Booting Node 0 Processor 5 APIC 0xa
[  103.961492] CPU5 is up
[  103.961509] smpboot: Booting Node 0 Processor 6 APIC 0xc
[  103.964275] CPU6 is up
[  103.964294] smpboot: Booting Node 0 Processor 7 APIC 0xe
[  103.967016] CPU7 is up
[  103.967033] smpboot: Booting Node 0 Processor 8 APIC 0x1
[  103.970015] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[  103.970045] CPU8 is up
[  103.970067] smpboot: Booting Node 0 Processor 9 APIC 0x3
[  103.972196] Spurious APIC interrupt (vector 0xFF) on CPU#9, should neve=
r happen.
[  103.972808] CPU9 is up
[  103.972826] smpboot: Booting Node 0 Processor 10 APIC 0x5
[  103.974956] Spurious APIC interrupt (vector 0xFF) on CPU#10, should nev=
er happen.
[  103.975566] CPU10 is up
[  103.975583] smpboot: Booting Node 0 Processor 11 APIC 0x7
[  103.977712] Spurious APIC interrupt (vector 0xFF) on CPU#11, should nev=
er happen.
[  103.978453] CPU11 is up
[  103.978469] smpboot: Booting Node 0 Processor 12 APIC 0x9
[  103.980603] Spurious APIC interrupt (vector 0xFF) on CPU#12, should nev=
er happen.
[  103.981237] CPU12 is up
[  103.981254] smpboot: Booting Node 0 Processor 13 APIC 0xb
[  103.983388] Spurious APIC interrupt (vector 0xFF) on CPU#13, should nev=
er happen.
[  103.984048] CPU13 is up
[  103.984068] smpboot: Booting Node 0 Processor 14 APIC 0xd
[  103.986204] Spurious APIC interrupt (vector 0xFF) on CPU#14, should nev=
er happen.
[  103.986979] CPU14 is up
[  103.986996] smpboot: Booting Node 0 Processor 15 APIC 0xf
[  103.989132] Spurious APIC interrupt (vector 0xFF) on CPU#15, should nev=
er happen.
[  103.989951] CPU15 is up
[  103.991737] ACPI: PM: Waking up from system sleep state S3
[  104.427752] thunderbolt 0000:71:00.0: control channel starting...
[  104.427756] thunderbolt 0000:71:00.0: starting TX ring 0
[  104.427764] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[  104.427767] thunderbolt 0000:71:00.0: starting RX ring 0
[  104.427774] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[  104.427781] thunderbolt 0000:71:00.0: resuming...
[  104.427783] thunderbolt 0000:71:00.0: 0: resuming switch
[  104.427785] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[  104.428143] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  104.429320] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  104.429343] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  104.430097] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  104.430101] thunderbolt 0000:71:00.0: 0: disabling wakeup
[  104.433108] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[  104.433190] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[  104.433272] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[  104.433452] thunderbolt 0000:71:00.0: 1: resuming switch
[  104.433557] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[  104.433752] thunderbolt 0000:71:00.0: 1: link: USB4
[  104.433754] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  104.433969] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[  104.434022] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[  104.434077] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  104.434081] thunderbolt 0000:71:00.0: 1: disabling wakeup
[  104.434982] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  104.435796] thunderbolt 0000:71:00.0: acking hot plug event on 1:2
[  104.438564] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[  104.438668] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  104.438674] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  104.439025] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[  104.439594] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[  104.440018] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[  104.440278] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[  104.441485] thunderbolt 0000:71:00.0: acking hot unplug event on 1:2
[  104.441994] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  104.443147] thunderbolt 0000:71:00.0: 0:2: total credits changed 174 ->=
 174
[  104.443355] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[  104.444083] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  104.444085] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  104.444088] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  104.444176] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0xd6d8c00=
0
[  104.444179] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x000098e=
2
[  104.444181] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[  104.444531] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x9=
8e2d6d8
[  104.445399] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[  104.446342] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  104.446345] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[  104.446479] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[  104.446612] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[  104.447104] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  104.447538] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[  104.447693] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  104.447696] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[  104.447699] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  104.447701] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[  104.447704] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  104.447706] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.447906] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  104.447908] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[  104.447910] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[  104.447913] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  104.447915] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  104.447917] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.447977] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[  104.447979] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[  104.448085] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  104.448088] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[  104.448090] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[  104.448093] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[  104.448095] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  104.448097] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  104.448309] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  104.448312] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[  104.448314] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  104.448316] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  104.448319] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  104.448321] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.448419] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  104.448594] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  104.448597] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[  104.448735] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[  104.448989] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[  104.449141] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  104.449144] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[  104.449147] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  104.449149] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[  104.449152] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  104.449154] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.449353] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  104.449356] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[  104.449358] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[  104.449361] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  104.449363] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  104.449366] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.449427] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[  104.449429] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[  104.449532] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  104.449535] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[  104.449537] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[  104.449540] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[  104.449542] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[  104.449545] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.449751] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  104.449753] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[  104.449754] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  104.449756] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  104.449758] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  104.449759] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.449852] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  104.449997] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[  104.559116] thunderbolt 0000:71:00.0: resume finished
[  104.559171] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[  104.559197] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[  104.559370] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[  104.559376] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[  104.559489] thunderbolt 0000:71:00.0: 0:10: DP IN available
[  104.559584] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[  104.560146] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[  104.560150] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[  104.560666] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[  104.561087] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[  104.561324] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  104.561392] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  104.561532] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  104.561588] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  104.561645] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[  104.561655] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[  104.562002] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  104.562006] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  104.562175] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[  104.562179] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[  104.562396] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  104.562399] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[  104.562402] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[  104.562405] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  104.562408] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[  104.562410] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  104.562619] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  104.562621] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[  104.562624] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[  104.562627] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  104.562629] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[  104.562632] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.562694] thunderbolt 0000:71:00.0: Video path activation complete
[  104.562696] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[  104.562851] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  104.562853] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[  104.562856] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[  104.562859] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  104.562861] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/1=
 Shared Buffer (In/Eg): 0/0
[  104.562864] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  104.563070] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  104.563072] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[  104.563075] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[  104.563077] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  104.563079] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  104.563082] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.563146] thunderbolt 0000:71:00.0: AUX TX path activation complete
[  104.563149] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[  104.563259] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[  104.563261] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[  104.563264] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[  104.563267] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[  104.563269] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  104.563272] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  104.563520] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  104.563522] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[  104.563525] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[  104.563528] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  104.563530] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  104.563533] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  104.563629] thunderbolt 0000:71:00.0: AUX RX path activation complete
[  104.564003] thunderbolt 0000:71:00.0: 0:11: DP IN available
[  104.564057] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[  104.564059] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[  104.564065] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 0)
[  104.564068] thunderbolt 0000:71:00.0: hotplug event for upstream port 1=
:2 (unplug: 1)
[  104.564071] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[  104.589290] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  104.674245] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  104.738295] pci 0000:00:00.0: enhanced atomics disabled
[  104.739455] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[  104.739976] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[  104.740004] amdgpu 0000:72:00.0: PSP is resuming...
[  104.740872] nvme nvme0: D3 entry latency set to 10 seconds
[  104.750212] nvme nvme0: 16/0/0 default/read/poll queues
[  104.754206] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  104.764029] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[  104.833893] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  104.913952] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  104.994193] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  105.062087] ata3: SATA link down (SStatus 0 SControl 300)
[  105.062360] ata1: SATA link down (SStatus 0 SControl 300)
[  105.062438] ata4: SATA link down (SStatus 0 SControl 300)
[  105.074127] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  105.153946] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  105.218766] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[  105.225247] sd 1:0:0:0: [sda] Starting disk
[  105.231716] ata2.00: configured for UDMA/133
[  105.233975] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  105.313874] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  105.393618] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[  105.393792] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  105.401795] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[  105.401798] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[  105.401801] amdgpu 0000:72:00.0: SMU is resuming...
[  105.428618] amdgpu 0000:72:00.0: SMU is resumed successfully!
[  105.436556] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[  105.436584] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[  105.437487] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  105.437493] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  105.437496] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  105.438133] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  105.438815] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  105.438818] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  105.438821] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  105.439424] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 02
[  105.440070] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[  105.440089] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  105.440096] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  105.440102] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[  105.440109] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  105.440114] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  105.440119] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[  105.440125] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  105.440130] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  105.440135] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[  105.460160] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  105.460178] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  105.460185] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  105.460819] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  105.461514] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  105.461517] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  105.461519] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  105.462132] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  105.462733] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.463950] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.465169] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.466378] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.467596] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.468813] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.470032] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.471241] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.472446] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.473652] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.474096] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  105.474857] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.476062] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.477267] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.478472] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.479678] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.480884] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.482089] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.483294] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.484499] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.485704] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.486909] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.488114] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.489325] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.490530] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.491735] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.492940] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.494146] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.495351] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.496556] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.497761] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.498968] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.500173] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  105.500177] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  105.500181] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[  105.500814] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  105.501540] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  105.502137] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  105.539901] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[  105.539962] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  105.540107] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  105.540112] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  105.540316] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  105.540586] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  105.540630] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  105.540842] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  105.540880] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  105.540884] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/18720 Mb/s
[  105.541440] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[  105.541461] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  105.541841] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[  105.541846] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[  105.541848] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[  105.541916] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[  105.541919] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[  105.542037] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[  105.542767] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[  105.543366] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[  105.543963] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[  105.543967] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[  105.544561] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[  105.545292] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[  105.545923] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[  105.546520] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[  105.547380] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[  105.547384] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[  105.547388] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[  105.547391] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[  105.547987] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[  105.548584] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[  105.549196] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[  105.549786] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[  105.550378] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[  105.550975] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[  105.551572] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[  105.552169] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[  105.552766] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[  105.553362] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[  105.553675] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[  105.553679] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[  105.554015] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[  105.554604] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[  105.554608] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[  105.585842] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  105.585848] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  105.585853] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  105.585857] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  105.585862] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  105.585866] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  105.585876] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[  105.585880] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[  105.586473] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[  105.587107] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[  105.587702] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[  105.587705] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[  105.587709] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[  105.587712] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[  105.587715] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[  105.587719] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[  105.587723] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000637e96f7 is now Connected prev_sink=3D000000000=
55ef9b7 edid same=3D1
[  105.589460] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  105.589464] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  105.592676] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  105.618193] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  105.618797] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  105.618801] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  105.619403] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  105.619407] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  105.619712] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  105.620325] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  105.620927] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  105.621530] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  105.624430] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  105.624738] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  105.625053] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  105.625369] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  105.630034] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  105.660000] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  105.663319] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  105.680509] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  105.682552] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  105.699104] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  105.699413] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  105.719613] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  105.719626] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  105.721724] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[  105.722323] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  105.722330] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  105.723152] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D1
[  105.723157] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000637e96f7
[  105.723167] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  105.723173] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  105.723178] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  105.723183] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  105.723187] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  105.723192] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  105.723789] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[  105.723794] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  105.723798] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  105.723802] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  105.723806] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  105.723811] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  105.723815] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  105.723820] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  105.723824] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  105.723827] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  105.723830] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[  105.723851] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  105.723863] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  105.723866] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  105.723871] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  105.723875] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[  105.723885] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  105.723896] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  105.723900] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  105.723903] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  105.723907] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[  105.723917] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  105.723928] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  105.723931] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  105.723935] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  105.723938] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[  105.723949] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  105.723960] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  105.723963] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  105.723966] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  105.723970] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[  105.724052] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.724068] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.724166] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.724172] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  105.724190] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x0000000027d013b6
[  105.724225] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.724228] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.724230] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.724255] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.724257] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.724260] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.724262] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.724265] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.724267] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.724276] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[  105.724282] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
000021543f9b: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[  105.724287] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[  105.724291] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[  105.724293] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[  105.724295] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[  105.724449] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[  105.724468] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  105.724475] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[  105.724479] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[  105.724483] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[  105.724521] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  105.724526] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[  105.724547] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[  105.724550] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[  105.724572] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[  105.724575] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[  105.724596] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[  105.724599] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[  105.724705] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[  105.724710] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[  105.724716] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[  105.725321] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  105.725325] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  105.749865] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(000000002fde832c) mode(1)
[  105.765551] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[  105.766274] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  105.767016] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  105.767615] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  105.770896] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  105.772930] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  105.773533] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[  105.773536] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[  105.774140] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  105.774143] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  105.774737] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  105.774742] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  105.775052] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  105.775661] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  105.776267] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  105.776870] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  105.779758] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  105.780067] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  105.780388] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  105.780708] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  105.785393] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  105.815352] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  105.818684] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  105.835926] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  105.837971] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  105.854511] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  105.854820] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  105.869617] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  105.869630] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  105.869646] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[  105.870130] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[  105.870431] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[  105.870436] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[  105.870442] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  105.871443] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  105.871447] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  105.871449] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  105.871453] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  105.871456] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  105.871484] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[  105.873528] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  105.873536] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[  105.873541] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  105.873544] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.873548] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[  105.873550] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  105.873554] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.873557] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[  105.873560] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  105.873563] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.873566] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  105.873569] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  105.873572] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.873574] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  105.873577] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[  105.873581] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  105.873584] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[  105.873587] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  105.873590] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.873593] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[  105.873596] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  105.873599] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.873602] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[  105.873605] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  105.873608] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.873611] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[  105.873614] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  105.873617] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.874171] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  105.885120] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  105.885135] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  105.885139] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[  105.885145] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[  105.885150] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  105.885679] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[  105.885694] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[  105.900028] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  105.900033] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  105.900065] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  105.900070] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  105.900073] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  105.900076] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D00000000637e96f7 type=3D1 sink_signal=3D32 sink_=
count=3D0 edid_name=3DDELL U3225QE mst_capable=3D0 mst_alloc_streams=3D0
[  105.900079] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  105.900083] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  105.900086] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  105.900088] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  105.900091] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  105.900094] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[  105.900111] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  105.900138] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[  105.900140] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[  105.900142] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[  105.900143] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[  105.900145] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[  105.900146] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[  105.900148] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[  105.900149] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[  105.900151] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[  105.900152] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[  105.900154] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[  105.900156] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[  105.900158] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[  105.900159] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[  105.902758] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  105.902838] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.902843] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.902847] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.902854] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.902857] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.902860] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.902864] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.902867] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.902870] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.902893] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  105.902898] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  105.902902] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.902906] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  105.902910] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  105.902914] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  105.902922] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[  105.953733] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[  105.953742] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  105.953747] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  105.953755] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  105.983635] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  105.983649] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  105.983654] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  105.983659] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  105.983663] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  105.983667] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  105.983901] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  105.983909] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  105.983915] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  105.983922] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  105.983928] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  105.983934] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  105.983944] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  105.983951] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  105.983955] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  105.984000] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.984022] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.984142] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.984156] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  105.984161] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.984266] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.984280] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  105.984283] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.984390] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.984405] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  105.984409] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.984508] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.984521] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  105.984524] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.984623] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.984635] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  105.984639] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.984728] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.984737] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  105.984739] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.984829] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.984838] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.984924] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.984934] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.985013] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985022] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.985101] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985110] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.985188] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985197] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  105.985282] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985293] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  105.985377] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985388] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  105.985470] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985481] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  105.985547] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985555] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.985621] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985629] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.985705] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985715] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.985777] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985783] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.985840] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985846] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.985904] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985910] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.985977] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.985984] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.986051] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986057] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.986124] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986131] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.986197] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986204] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.986271] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986278] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  105.986356] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986367] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  105.986447] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986458] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  105.986533] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986544] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  105.986619] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986629] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  105.986704] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986715] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  105.986789] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986800] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  105.986874] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986885] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  105.986945] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.986951] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  105.987006] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987012] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  105.987069] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987075] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  105.987145] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987155] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  105.987229] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987239] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  105.987313] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987323] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  105.987396] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987407] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  105.987467] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987474] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  105.987528] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987534] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  105.987589] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987595] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  105.987663] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987674] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  105.987733] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987739] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  105.987793] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987799] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  105.987852] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987858] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  105.987927] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  105.987937] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  105.988000] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  105.988003] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  105.988007] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  105.988011] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  105.988015] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  105.988018] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  105.988022] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  105.988025] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  105.988029] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  105.988032] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  105.988035] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  105.988039] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  105.988042] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  105.988046] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  105.988049] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  105.988053] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  105.988056] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  105.988060] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  105.988063] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  105.988066] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  105.988070] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  105.988074] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  105.988077] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  105.988081] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  105.988084] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  105.988087] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  105.988091] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  105.988094] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  105.988098] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  105.988101] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  105.988105] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  105.988108] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  105.988112] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  105.988115] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  105.988119] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  105.988122] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  105.988125] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  105.988129] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  105.988132] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  105.988136] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  105.988139] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  105.988143] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  105.988146] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  105.988150] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  105.988153] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  105.988156] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  105.988160] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  105.988163] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  105.988167] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  105.988170] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  105.988174] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  105.988177] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  105.988181] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  105.988184] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  105.988187] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  105.988190] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  105.988193] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  105.988196] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  105.988201] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  105.988204] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  105.988207] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  105.988210] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  105.988213] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  105.988216] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  105.988219] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  105.988224] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  105.988229] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  105.988233] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  105.988238] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  105.988311] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  105.988360] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.988365] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.988367] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.988374] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.988376] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.988378] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.988381] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.988383] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.988385] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  105.988409] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  105.988413] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  105.988416] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  105.988419] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  105.988421] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  105.988424] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  106.017233] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  106.017244] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[  106.017250] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  106.035078] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  106.035087] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  106.035096] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  106.067056] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  106.067071] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  106.067076] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  106.067080] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  106.067085] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  106.067089] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  106.067325] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  106.067333] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  106.067339] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  106.067345] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  106.067351] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  106.067357] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  106.067368] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  106.067374] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  106.067378] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  106.067424] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.067445] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.067557] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.067567] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  106.067570] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.067653] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.067663] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  106.067666] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.067749] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.067761] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  106.067763] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.067841] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.067851] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  106.067853] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.067931] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.067941] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  106.067943] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.068020] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068029] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  106.068032] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.068109] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068118] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.068191] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068201] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.068272] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068281] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.068353] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068362] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.068433] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068443] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  106.068520] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068535] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  106.068610] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068621] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  106.068695] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068706] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  106.068782] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068790] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.068856] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068864] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.068941] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.068954] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.069015] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069022] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.069078] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069084] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.069141] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069148] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.069206] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069213] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.069279] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069285] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.069352] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069359] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.069425] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069432] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.069489] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069496] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  106.069565] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069576] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  106.069650] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069660] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  106.069734] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069745] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  106.069819] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069830] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  106.069911] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.069922] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  106.069996] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070007] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  106.070080] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070091] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  106.070150] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070156] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  106.070211] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070217] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  106.070273] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070279] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  106.070348] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070359] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  106.070431] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070442] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  106.070515] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070526] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  106.070600] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070610] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  106.070671] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070677] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  106.070732] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070738] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  106.070792] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070798] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  106.070867] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070877] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  106.070936] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.070942] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  106.070996] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.071002] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  106.071056] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.071062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  106.071130] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  106.071141] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  106.071203] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  106.071207] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  106.071211] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  106.071215] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  106.071218] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  106.071222] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  106.071225] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  106.071228] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  106.071232] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  106.071235] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  106.071239] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  106.071242] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  106.071246] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  106.071249] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  106.071252] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  106.071256] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  106.071259] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  106.071263] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  106.071266] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  106.071270] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  106.071273] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  106.071276] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  106.071280] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  106.071283] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  106.071287] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  106.071290] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  106.071294] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  106.071297] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  106.071300] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  106.071304] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  106.071307] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  106.071311] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  106.071314] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  106.071318] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  106.071321] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  106.071325] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  106.071328] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  106.071332] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  106.071335] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  106.071338] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  106.071342] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  106.071345] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  106.071349] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  106.071352] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  106.071356] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  106.071359] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  106.071363] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  106.071366] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  106.071369] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  106.071373] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  106.071376] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  106.071380] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  106.071382] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  106.071385] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  106.071388] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  106.071391] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  106.071394] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  106.071397] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  106.071401] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  106.071403] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  106.071406] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  106.071409] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  106.071412] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  106.071415] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  106.071418] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  106.071422] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  106.071427] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  106.071430] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  106.071434] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  106.083749] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  106.083845] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.083851] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.083855] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.083862] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.083865] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.083869] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.083872] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.083875] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.083879] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  106.083903] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  106.083908] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  106.083912] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  106.083916] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  106.083920] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  106.083924] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  106.117058] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  107.091191] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[  107.092026] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 01
[  107.949230] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  107.949244] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  111.036836] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[  111.036854] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[  111.036861] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[  111.036867] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[  111.042307] PM: resume devices took 6.310 seconds
[  111.043187] OOM killer enabled.
[  111.043189] Restarting tasks: Starting
[  111.043426] Restarting tasks: Done
[  111.043437] efivarfs: resyncing variable state
[  111.043944] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  111.044115] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  111.046678] efivarfs: finished resyncing variable state
[  111.065857] PM: suspend exit
[  111.100554] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  111.100640] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.100647] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.100651] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.100657] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.100661] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.100666] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.100670] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.100674] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.100678] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.100701] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  111.100706] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  111.100711] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.100716] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  111.100721] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  111.100726] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  111.119158] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[  111.119182] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[  111.119201] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[  111.119219] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[  111.119236] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[  111.119254] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[  111.119271] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[  111.119289] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[  111.119306] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[  111.119323] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[  111.119341] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[  111.119625] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[  111.133751] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  111.141681] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  111.141740] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.141744] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.141747] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.141751] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.141754] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.141757] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.141759] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.141762] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.141765] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  111.141782] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  111.141786] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  111.141789] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  111.141792] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  111.141795] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  111.141798] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  111.158729] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[  111.159244] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[  111.159326] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x102918000 size 0x2000
[  111.159341] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10291a000 size 0x2000
[  111.159355] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10291c000 size 0x2000
[  111.159369] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10291e000 size 0x2000
[  111.159381] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[  111.159394] amdxdna 0000:73:00.1: [drm:amdxdna_pm_resume [amdxdna]] Res=
ume done ret 0
[  111.167122] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  116.998182] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware=
 suspended
[  117.049147] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 400, H clock 800
[  117.068951] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Su=
spend done ret 0
[  124.448688] r8169 0000:05:00.0 enp5s0: Link is Down
[  126.835454] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  126.835482] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  126.926838] PM: suspend entry (deep)
[  126.941013] Filesystems sync: 0.014 seconds
[  126.946854] Freezing user space processes
[  126.950065] Freezing user space processes completed (elapsed 0.003 seco=
nds)
[  126.950069] OOM killer disabled.
[  126.950071] Freezing remaining freezable tasks
[  126.951195] Freezing remaining freezable tasks completed (elapsed 0.001=
 seconds)
[  126.951215] printk: Suspending console(s) (use no_console_suspend to de=
bug)
[  126.964133] queueing ieee80211 work while going to suspend
[  126.968008] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] fbdev: re=
t=3D0
[  126.968024] amdgpu 0000:72:00.0: [drm:drm_client_dev_suspend] kfd: ret=
=3D0
[  126.971488] amdgpu 0000:72:00.0: [drm:dm_update_crtc_state] Disabling D=
RM crtc: 411
[  126.971498] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000a01349c3
[  126.971509] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  126.971641] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 0 streams
[  126.971664] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: CUR PHY(2) - enc_id(4)
[  126.971715] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  126.971719] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  126.971721] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  126.971725] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  126.971728] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  126.971737] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  126.971744] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
Reset mpcc for pipe 0
[  126.984636] amdgpu 0000:72:00.0: [drm:mpc2_assert_idle_mpcc] REG_WAIT t=
aking a while: 5ms in mpc2_assert_idle_mpcc line:475
[  126.984649] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  126.984653] amdgpu 0000:72:00.0: [drm:dcn20_post_unlock_program_front_e=
nd] Power down front end 0
[  126.984665] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  126.988997] sd 1:0:0:0: [sda] Synchronizing SCSI cache
[  126.990677] ata2.00: Entering standby power mode
[  127.001304] amdgpu 0000:72:00.0: [drm:optc314_disable_crtc] REG_WAIT ta=
king a while: 7ms in optc314_disable_crtc line:141
[  127.001317] amdgpu 0000:72:00.0: [drm:link_set_dpms_off] link_set_dpms_=
off pipe_ctx dispname=3DDELL U3225QE signal=3D20 link=3D3 sink_count=3D0
[  127.001352] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  127.051745] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  127.060701] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  127.069384] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  127.069404] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  127.070118] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Disabling FE=
C at link encoder inst 1
[  127.070854] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 00
[  127.071046] amdgpu 0000:72:00.0: [drm:dcn31_reset_hw_ctx_wrap] Reset ba=
ck end for pipe 0, tg:0
[  127.071053] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(000000002fde832c) mode(1)
[  127.071062] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  127.071066] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  127.071068] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  127.072724] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  127.072732] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  127.072736] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 3
[  127.072740] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  127.072743] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  127.072748] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  127.072781] [drm:amdgpu_dm_irq_suspend] DM_IRQ: suspend
[  127.089061] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  127.118768] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  128.687072] PM: suspend devices took 1.730 seconds
[  128.910017] thunderbolt 0000:71:00.0: suspending...
[  128.910021] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): deactivating
[  128.910750] thunderbolt 0000:71:00.0: deactivating Video path from 0:10=
 to 1:13
[  128.911232] thunderbolt 0000:71:00.0: 1:1: adding -18 NFC credits to 18
[  128.911290] thunderbolt 0000:71:00.0: deactivating AUX TX path from 0:1=
0 to 1:13
[  128.911690] thunderbolt 0000:71:00.0: deactivating AUX RX path from 1:1=
3 to 0:10
[  128.912171] thunderbolt 0000:71:00.0: 0:10: detached from bandwidth gro=
up 1
[  128.912562] thunderbolt 0000:71:00.0: 0: released DP resource for port =
10
[  128.912566] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  128.912789] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  128.912915] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  128.912966] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/36000 Mb/s
[  128.913096] thunderbolt 0000:71:00.0: 0: suspending switch
[  128.913099] thunderbolt 0000:71:00.0: 1: suspending switch
[  128.913102] thunderbolt 0000:71:00.0: 1: enabling wakeup: 0x1f
[  128.913730] thunderbolt 0000:71:00.0: 0: enabling wakeup: 0x1f
[  128.914791] thunderbolt 0000:71:00.0: suspend finished
[  128.914793] thunderbolt 0000:71:00.0: stopping RX ring 0
[  128.914797] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 21 (0x200001 -> 0x1)
[  128.914811] thunderbolt 0000:71:00.0: stopping TX ring 0
[  128.914815] thunderbolt 0000:71:00.0: disabling interrupt at register 0=
x38200 bit 0 (0x1 -> 0x0)
[  128.914825] thunderbolt 0000:71:00.0: control channel stopped
[  129.068808] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  129.121070] ACPI: PM: Preparing to enter system sleep state S3
[  129.432055] ACPI: PM: Saving platform NVS memory
[  129.432558] Disabling non-boot CPUs ...
[  129.434569] smpboot: CPU 15 is now offline
[  129.436556] smpboot: CPU 14 is now offline
[  129.438362] smpboot: CPU 13 is now offline
[  129.440242] smpboot: CPU 12 is now offline
[  129.441964] smpboot: CPU 11 is now offline
[  129.443797] smpboot: CPU 10 is now offline
[  129.445549] smpboot: CPU 9 is now offline
[  129.447353] smpboot: CPU 8 is now offline
[  129.447529] Spectre V2 : Update user space SMT mitigation: STIBP off
[  129.449092] smpboot: CPU 7 is now offline
[  129.450832] smpboot: CPU 6 is now offline
[  129.452509] smpboot: CPU 5 is now offline
[  129.454233] smpboot: CPU 4 is now offline
[  129.455912] smpboot: CPU 3 is now offline
[  129.457573] smpboot: CPU 2 is now offline
[  129.459637] smpboot: CPU 1 is now offline
[  129.460477] ACPI: PM: Low-level resume complete
[  129.460507] ACPI: PM: Restoring platform NVS memory
[  129.540452] AMD-Vi: Virtual APIC enabled
[  129.642805] AMD-Vi: Virtual APIC enabled
[  129.642851] LVT offset 0 assigned for vector 0x400
[  129.643418] Enabling non-boot CPUs ...
[  129.643464] smpboot: Booting Node 0 Processor 1 APIC 0x2
[  129.646212] CPU1 is up
[  129.646232] smpboot: Booting Node 0 Processor 2 APIC 0x4
[  129.648931] CPU2 is up
[  129.648949] smpboot: Booting Node 0 Processor 3 APIC 0x6
[  129.651637] CPU3 is up
[  129.651654] smpboot: Booting Node 0 Processor 4 APIC 0x8
[  129.654453] CPU4 is up
[  129.654484] smpboot: Booting Node 0 Processor 5 APIC 0xa
[  129.657199] CPU5 is up
[  129.657225] smpboot: Booting Node 0 Processor 6 APIC 0xc
[  129.660089] CPU6 is up
[  129.660113] smpboot: Booting Node 0 Processor 7 APIC 0xe
[  129.662924] CPU7 is up
[  129.662949] smpboot: Booting Node 0 Processor 8 APIC 0x1
[  129.665735] Spectre V2 : Update user space SMT mitigation: STIBP always=
-on
[  129.665770] CPU8 is up
[  129.665795] smpboot: Booting Node 0 Processor 9 APIC 0x3
[  129.667959] Spurious APIC interrupt (vector 0xFF) on CPU#9, should neve=
r happen.
[  129.668717] CPU9 is up
[  129.668739] smpboot: Booting Node 0 Processor 10 APIC 0x5
[  129.670869] Spurious APIC interrupt (vector 0xFF) on CPU#10, should nev=
er happen.
[  129.671483] CPU10 is up
[  129.671509] smpboot: Booting Node 0 Processor 11 APIC 0x7
[  129.673644] Spurious APIC interrupt (vector 0xFF) on CPU#11, should nev=
er happen.
[  129.674251] CPU11 is up
[  129.674280] smpboot: Booting Node 0 Processor 12 APIC 0x9
[  129.676412] Spurious APIC interrupt (vector 0xFF) on CPU#12, should nev=
er happen.
[  129.677166] CPU12 is up
[  129.677191] smpboot: Booting Node 0 Processor 13 APIC 0xb
[  129.679324] Spurious APIC interrupt (vector 0xFF) on CPU#13, should nev=
er happen.
[  129.679972] CPU13 is up
[  129.679996] smpboot: Booting Node 0 Processor 14 APIC 0xd
[  129.682130] Spurious APIC interrupt (vector 0xFF) on CPU#14, should nev=
er happen.
[  129.682774] CPU14 is up
[  129.682798] smpboot: Booting Node 0 Processor 15 APIC 0xf
[  129.684935] Spurious APIC interrupt (vector 0xFF) on CPU#15, should nev=
er happen.
[  129.685724] CPU15 is up
[  129.688031] ACPI: PM: Waking up from system sleep state S3
[  130.142682] thunderbolt 0000:71:00.0: control channel starting...
[  130.142688] thunderbolt 0000:71:00.0: starting TX ring 0
[  130.142697] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 0 (0x0 -> 0x1)
[  130.142701] thunderbolt 0000:71:00.0: starting RX ring 0
[  130.142708] thunderbolt 0000:71:00.0: enabling interrupt at register 0x=
38200 bit 21 (0x1 -> 0x200001)
[  130.142717] thunderbolt 0000:71:00.0: resuming...
[  130.142720] thunderbolt 0000:71:00.0: 0: resuming switch
[  130.142722] thunderbolt 0000:71:00.0: restoring Switch at 0x0 (depth: 0=
, up port: 5)
[  130.142839] thunderbolt 0000:71:00.0: acking hot plug event on 0:1
[  130.143989] thunderbolt 0000:71:00.0: acking hot plug event on 0:2
[  130.144040] thunderbolt 0000:71:00.0: 0:1: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  130.145129] thunderbolt 0000:71:00.0: 0:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  130.145137] thunderbolt 0000:71:00.0: 0: disabling wakeup
[  130.147741] thunderbolt 0000:71:00.0: 0: TMU: supports uni-directional =
mode
[  130.147824] thunderbolt 0000:71:00.0: 0: TMU: current mode: off
[  130.147905] thunderbolt 0000:71:00.0: 0:1: is connected, link is up (st=
ate: 2)
[  130.148092] thunderbolt 0000:71:00.0: 1: resuming switch
[  130.148198] thunderbolt 0000:71:00.0: restoring Switch at 0x1 (depth: 1=
, up port: 1)
[  130.148395] thunderbolt 0000:71:00.0: 1: link: USB4
[  130.148399] thunderbolt 0000:71:00.0: 1: TBT3 support: yes, xHCI: no
[  130.148614] thunderbolt 0000:71:00.0: 1: PCIe wake: no, USB3 wake: no
[  130.148666] thunderbolt 0000:71:00.0: 1:1: USB4 wake: yes, connection w=
ake: no, disconnection wake: no
[  130.148719] thunderbolt 0000:71:00.0: 1:3: USB4 wake: no, connection wa=
ke: no, disconnection wake: no
[  130.148723] thunderbolt 0000:71:00.0: 1: disabling wakeup
[  130.151522] thunderbolt 0000:71:00.0: 1: TMU: supports uni-directional =
mode
[  130.151623] thunderbolt 0000:71:00.0: 1: TMU: current mode: off
[  130.151630] thunderbolt 0000:71:00.0: 0: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  130.151952] thunderbolt 0000:71:00.0: 0: TMU: mode set to: bi-direction=
al, HiFi
[  130.152536] thunderbolt 0000:71:00.0: 0:10: DP IN resource available
[  130.152942] thunderbolt 0000:71:00.0: 0:11: DP IN resource available
[  130.153201] thunderbolt 0000:71:00.0: 0:2: is connected, link is up (st=
ate: 2)
[  130.154678] thunderbolt 0000:71:00.0: 0:2: total credits changed 174 ->=
 174
[  130.154782] thunderbolt 0000:71:00.0: acking hot plug event on 1:13
[  130.154850] thunderbolt 0000:71:00.0: acking hot unplug event on 0:2
[  130.155667] thunderbolt 0000:71:00.0: 1: link width set to symmetric, d=
ual lanes
[  130.157049] thunderbolt 0000:71:00.0: 1:1: CLx: CL0s/CL1 supported
[  130.157052] thunderbolt 0000:71:00.0: 0:1: CLx: CL0s/CL1 not supported
[  130.157055] thunderbolt 0000:71:00.0: 1: TMU: mode change off -> bi-dir=
ectional, HiFi requested
[  130.157134] thunderbolt 0000:71:00.0: 0: TMU: local_time[0]=3D0x441f200=
0
[  130.157137] thunderbolt 0000:71:00.0: 0: TMU: local_time[1]=3D0x000099c=
e
[  130.157139] thunderbolt 0000:71:00.0: 0: TMU: local_time[2]=3D0x0010000=
0
[  130.157493] thunderbolt 0000:71:00.0: 1: TMU: updated local time to 0x9=
9ce441f
[  130.158351] thunderbolt 0000:71:00.0: 1: TMU: mode set to: bi-direction=
al, HiFi
[  130.159280] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): activating
[  130.159284] thunderbolt 0000:71:00.0: deactivating USB3 Down path from =
0:8 to 1:16
[  130.159413] thunderbolt 0000:71:00.0: deactivating USB3 Up path from 1:=
16 to 0:8
[  130.159541] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): allocating i=
nitial bandwidth 9000/9000 Mb/s
[  130.160048] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  130.160463] thunderbolt 0000:71:00.0: activating USB3 Down path from 0:=
8 to 1:16
[  130.160618] thunderbolt 0000:71:00.0: 0:8: Writing hop 0
[  130.160620] thunderbolt 0000:71:00.0: 0:8:  In HopID: 8 =3D> Out port: =
1 Out HopID: 8
[  130.160623] thunderbolt 0000:71:00.0: 0:8:   Weight: 2 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  130.160626] thunderbolt 0000:71:00.0: 0:8:    Counter enabled: 0 Counte=
r index: 2047
[  130.160628] thunderbolt 0000:71:00.0: 0:8:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  130.160631] thunderbolt 0000:71:00.0: 0:8:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.160832] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  130.160834] thunderbolt 0000:71:00.0: 1:1:  In HopID: 8 =3D> Out port: =
16 Out HopID: 8
[  130.160836] thunderbolt 0000:71:00.0: 1:1:   Weight: 2 Priority: 3 Cred=
its: 14 Drop: 0 PM: 0
[  130.160839] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  130.160841] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  130.160844] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.160903] thunderbolt 0000:71:00.0: USB3 Down path activation complet=
e
[  130.160906] thunderbolt 0000:71:00.0: activating USB3 Up path from 1:16=
 to 0:8
[  130.161022] thunderbolt 0000:71:00.0: 1:16: Writing hop 0
[  130.161025] thunderbolt 0000:71:00.0: 1:16:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 8
[  130.161027] thunderbolt 0000:71:00.0: 1:16:   Weight: 2 Priority: 3 Cre=
dits: 2 Drop: 0 PM: 0
[  130.161030] thunderbolt 0000:71:00.0: 1:16:    Counter enabled: 0 Count=
er index: 2047
[  130.161032] thunderbolt 0000:71:00.0: 1:16:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  130.161034] thunderbolt 0000:71:00.0: 1:16:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  130.161247] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  130.161250] thunderbolt 0000:71:00.0: 0:1:  In HopID: 8 =3D> Out port: =
8 Out HopID: 8
[  130.161252] thunderbolt 0000:71:00.0: 0:1:   Weight: 2 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  130.161254] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  130.161257] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  130.161259] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.161354] thunderbolt 0000:71:00.0: USB3 Up path activation complete
[  130.161532] thunderbolt 0000:71:00.0: 0:6 <-> 1:9 (PCI): activating
[  130.161534] thunderbolt 0000:71:00.0: deactivating PCIe Down path from =
0:6 to 1:9
[  130.161668] thunderbolt 0000:71:00.0: deactivating PCIe Up path from 1:=
9 to 0:6
[  130.161936] thunderbolt 0000:71:00.0: activating PCIe Down path from 0:=
6 to 1:9
[  130.162088] thunderbolt 0000:71:00.0: 0:6: Writing hop 0
[  130.162090] thunderbolt 0000:71:00.0: 0:6:  In HopID: 8 =3D> Out port: =
1 Out HopID: 11
[  130.162093] thunderbolt 0000:71:00.0: 0:6:   Weight: 1 Priority: 3 Cred=
its: 0 Drop: 0 PM: 0
[  130.162096] thunderbolt 0000:71:00.0: 0:6:    Counter enabled: 0 Counte=
r index: 2047
[  130.162098] thunderbolt 0000:71:00.0: 0:6:   Flow Control (In/Eg): 0/1 =
Shared Buffer (In/Eg): 0/0
[  130.162101] thunderbolt 0000:71:00.0: 0:6:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.162299] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  130.162302] thunderbolt 0000:71:00.0: 1:1:  In HopID: 11 =3D> Out port:=
 9 Out HopID: 8
[  130.162304] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 3 Cred=
its: 32 Drop: 0 PM: 0
[  130.162307] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  130.162309] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  130.162312] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.162366] thunderbolt 0000:71:00.0: PCIe Down path activation complet=
e
[  130.162368] thunderbolt 0000:71:00.0: activating PCIe Up path from 1:9 =
to 0:6
[  130.162471] thunderbolt 0000:71:00.0: 1:9: Writing hop 0
[  130.162474] thunderbolt 0000:71:00.0: 1:9:  In HopID: 8 =3D> Out port: =
1 Out HopID: 10
[  130.162476] thunderbolt 0000:71:00.0: 1:9:   Weight: 1 Priority: 3 Cred=
its: 7 Drop: 0 PM: 0
[  130.162479] thunderbolt 0000:71:00.0: 1:9:    Counter enabled: 0 Counte=
r index: 2047
[  130.162481] thunderbolt 0000:71:00.0: 1:9:   Flow Control (In/Eg): 1/1 =
Shared Buffer (In/Eg): 0/0
[  130.162484] thunderbolt 0000:71:00.0: 1:9:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.162693] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  130.162695] thunderbolt 0000:71:00.0: 0:1:  In HopID: 10 =3D> Out port:=
 6 Out HopID: 8
[  130.162698] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 3 Cred=
its: 64 Drop: 0 PM: 0
[  130.162700] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  130.162703] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  130.162705] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.162809] thunderbolt 0000:71:00.0: PCIe Up path activation complete
[  130.162959] thunderbolt 0000:71:00.0: tunnels restarted, sleeping for 1=
00ms
[  130.272235] thunderbolt 0000:71:00.0: resume finished
[  130.272294] thunderbolt 0000:71:00.0: 0:1: got plug event for connected=
 port, ignoring
[  130.272315] thunderbolt 0000:71:00.0: 0:2: got plug event for connected=
 port, ignoring
[  130.272461] thunderbolt 0000:71:00.0: 1:13: DP OUT resource available a=
fter hotplug
[  130.272468] thunderbolt 0000:71:00.0: looking for DP IN <-> DP OUT pair=
s:
[  130.272593] thunderbolt 0000:71:00.0: 0:10: DP IN available
[  130.272662] thunderbolt 0000:71:00.0: 1:13: DP OUT available
[  130.273117] thunderbolt 0000:71:00.0: 0: allocated DP resource for port=
 10
[  130.273122] thunderbolt 0000:71:00.0: 0:10: attached to bandwidth group=
 1
[  130.273628] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 220/220, sc=
ale 0
[  130.274062] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): decreased ba=
ndwidth allocation to 900/900 Mb/s
[  130.274297] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  130.274353] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  130.274489] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  130.274545] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): consumed ban=
dwidth 1350/1350 Mb/s
[  130.274601] thunderbolt 0000:71:00.0: available bandwidth for new DP tu=
nnel 34650/34650 Mb/s
[  130.274612] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): activating
[  130.274975] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP IN maximum=
 supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  130.274979] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DP OUT maximu=
m supported bandwidth 8100 Mb/s x4 =3D 25920 Mb/s
[  130.275148] thunderbolt 0000:71:00.0: activating Video path from 0:10 t=
o 1:13
[  130.275152] thunderbolt 0000:71:00.0: 1:1: adding 18 NFC credits to 0
[  130.275369] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  130.275372] thunderbolt 0000:71:00.0: 0:10:  In HopID: 9 =3D> Out port:=
 1 Out HopID: 9
[  130.275375] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 1 Cre=
dits: 0 Drop: 0 PM: 0
[  130.275378] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  130.275381] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/0=
 Shared Buffer (In/Eg): 0/0
[  130.275384] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  130.275595] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  130.275598] thunderbolt 0000:71:00.0: 1:1:  In HopID: 9 =3D> Out port: =
13 Out HopID: 9
[  130.275601] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 1 Cred=
its: 0 Drop: 0 PM: 0
[  130.275603] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  130.275606] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 0/0 =
Shared Buffer (In/Eg): 0/0
[  130.275608] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.275670] thunderbolt 0000:71:00.0: Video path activation complete
[  130.275672] thunderbolt 0000:71:00.0: activating AUX TX path from 0:10 =
to 1:13
[  130.275840] thunderbolt 0000:71:00.0: 0:10: Writing hop 0
[  130.275843] thunderbolt 0000:71:00.0: 0:10:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 10
[  130.275846] thunderbolt 0000:71:00.0: 0:10:   Weight: 1 Priority: 2 Cre=
dits: 0 Drop: 0 PM: 0
[  130.275848] thunderbolt 0000:71:00.0: 0:10:    Counter enabled: 0 Count=
er index: 2047
[  130.275851] thunderbolt 0000:71:00.0: 0:10:   Flow Control (In/Eg): 0/1=
 Shared Buffer (In/Eg): 0/0
[  130.275853] thunderbolt 0000:71:00.0: 0:10:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  130.276059] thunderbolt 0000:71:00.0: 1:1: Writing hop 1
[  130.276061] thunderbolt 0000:71:00.0: 1:1:  In HopID: 10 =3D> Out port:=
 13 Out HopID: 8
[  130.276064] thunderbolt 0000:71:00.0: 1:1:   Weight: 1 Priority: 2 Cred=
its: 1 Drop: 0 PM: 0
[  130.276066] thunderbolt 0000:71:00.0: 1:1:    Counter enabled: 0 Counte=
r index: 2047
[  130.276069] thunderbolt 0000:71:00.0: 1:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  130.276071] thunderbolt 0000:71:00.0: 1:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.276136] thunderbolt 0000:71:00.0: AUX TX path activation complete
[  130.276138] thunderbolt 0000:71:00.0: activating AUX RX path from 1:13 =
to 0:10
[  130.276249] thunderbolt 0000:71:00.0: 1:13: Writing hop 0
[  130.276251] thunderbolt 0000:71:00.0: 1:13:  In HopID: 8 =3D> Out port:=
 1 Out HopID: 9
[  130.276254] thunderbolt 0000:71:00.0: 1:13:   Weight: 1 Priority: 2 Cre=
dits: 8 Drop: 0 PM: 0
[  130.276256] thunderbolt 0000:71:00.0: 1:13:    Counter enabled: 0 Count=
er index: 2047
[  130.276259] thunderbolt 0000:71:00.0: 1:13:   Flow Control (In/Eg): 1/1=
 Shared Buffer (In/Eg): 0/0
[  130.276261] thunderbolt 0000:71:00.0: 1:13:   Unknown1: 0x0 Unknown2: 0=
x0 Unknown3: 0x0
[  130.276482] thunderbolt 0000:71:00.0: 0:1: Writing hop 1
[  130.276485] thunderbolt 0000:71:00.0: 0:1:  In HopID: 9 =3D> Out port: =
10 Out HopID: 8
[  130.276487] thunderbolt 0000:71:00.0: 0:1:   Weight: 1 Priority: 2 Cred=
its: 2 Drop: 0 PM: 0
[  130.276490] thunderbolt 0000:71:00.0: 0:1:    Counter enabled: 0 Counte=
r index: 2047
[  130.276492] thunderbolt 0000:71:00.0: 0:1:   Flow Control (In/Eg): 1/0 =
Shared Buffer (In/Eg): 0/0
[  130.276494] thunderbolt 0000:71:00.0: 0:1:   Unknown1: 0x0 Unknown2: 0x=
0 Unknown3: 0x0
[  130.276591] thunderbolt 0000:71:00.0: AUX RX path activation complete
[  130.276983] thunderbolt 0000:71:00.0: 0:11: DP IN available
[  130.277037] thunderbolt 0000:71:00.0: 1:13: DP OUT in use
[  130.277038] thunderbolt 0000:71:00.0: 0:11: no suitable DP OUT adapter =
available, not tunneling
[  130.277043] thunderbolt 0000:71:00.0: 0:2: got unplug event for disconn=
ected port, ignoring
[  130.302197] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  130.386980] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  130.467266] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  130.471050] pci 0000:00:00.0: enhanced atomics disabled
[  130.472023] amdgpu 0000:72:00.0: [drm] PCIE GART of 512M enabled (table=
 at 0x0000008000300000).
[  130.472051] amdgpu 0000:72:00.0: PSP is resuming...
[  130.472226] pcieport 0000:00:02.2: PME: Spurious native interrupt!
[  130.473581] nvme nvme0: D3 entry latency set to 10 seconds
[  130.483015] nvme nvme0: 16/0/0 default/read/poll queues
[  130.495483] amdgpu 0000:72:00.0: reserve 0x4a00000 from 0x8070000000 fo=
r PSP TMR
[  130.547238] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  130.626937] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  130.707177] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  130.787343] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  130.804158] ata4: SATA link down (SStatus 0 SControl 300)
[  130.804185] ata3: SATA link down (SStatus 0 SControl 300)
[  130.804213] ata1: SATA link down (SStatus 0 SControl 300)
[  130.867343] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  130.947047] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  130.961884] ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
[  130.968433] sd 1:0:0:0: [sda] Starting disk
[  130.974963] ata2.00: configured for UDMA/133
[  131.026997] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  131.107000] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  131.123066] amdgpu 0000:72:00.0: RAS: optional ras ta ucode is not avai=
lable
[  131.131330] amdgpu 0000:72:00.0: RAP: optional rap ta ucode is not avai=
lable
[  131.131333] amdgpu 0000:72:00.0: SECUREDISPLAY: optional securedisplay =
ta ucode is not available
[  131.131336] amdgpu 0000:72:00.0: SMU is resuming...
[  131.157052] amdgpu 0000:72:00.0: SMU is resumed successfully!
[  131.164493] amdgpu 0000:72:00.0: [drm] DMUB hardware initialized: versi=
on=3D0x08006500
[  131.164518] amdgpu 0000:72:00.0: [drm:dm_resume] dc_enable_dmub_outbox:=
 dmub outbox notifications enabled
[  131.165418] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  131.165426] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  131.165431] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  131.166063] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  131.166748] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  131.166751] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  131.166754] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  131.167355] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX -> (ret=3D  1) 02
[  131.167658] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_early] DM_IR=
Q: early resume
[  131.167676] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D0, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  131.167683] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D0 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  131.167687] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D0: dc_sink didn't change.
[  131.167694] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D1, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  131.167698] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D1 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  131.167701] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D1: dc_sink didn't change.
[  131.167706] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D2, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  131.167709] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D2 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  131.167713] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D2: dc_sink didn't change.
[  131.192997] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0000 AUX -> (ret=3D 10) 14 1e 80 55 04 00 00 00 00 00
[  131.193006] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] is_lttpr_p=
resent =3D 1
[  131.193011] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Caps=
:=20
[  131.193644] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf003d AUX -> (ret=3D  3) 00 00 00
[  131.194334] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0040 AUX -> (ret=3D  6) 00 00 00 00 00 00
[  131.194338] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR IEEE=
 OUI:=20
[  131.194340] amdgpu 0000:72:00.0: [drm:dp_retrieve_lttpr_cap] LTTPR Devi=
ce ID:=20
[  131.194943] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  131.195546] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.196756] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.197578] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX read tim=
eout
[  131.197961] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.199166] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.200371] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.201576] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.202782] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.203987] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.205192] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.206396] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.207601] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.208806] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.210010] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.211215] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.212424] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.213629] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.214834] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.216038] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.217243] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.218448] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.219652] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.220857] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.222062] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.223266] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.224471] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.225675] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.226879] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.228084] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.229289] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.230493] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.231698] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.232902] amdgpu 0000:72:00.0: [drm:dm_dp_aux_transfer] AUX reply com=
mand not ACK: 0x01.
[  131.232907] amdgpu 0000:72:00.0: [drm:drm_dp_dpcd_access] AMDGPU DM aux=
 hw bus 3: Too many retries, giving up. First error: -5
[  131.232910] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf000a AUX <- (ret=3D -5)
[  131.233543] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  131.234269] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  131.234862] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  131.273047] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): DPRX capabili=
ties read completed
[  131.273054] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D 16) 12 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  131.273258] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  131.273263] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): reclaiming u=
nused bandwidth
[  131.273465] thunderbolt 0000:71:00.0: 0:1: link maximum bandwidth 36000=
/36000 Mb/s
[  131.273770] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  131.273813] thunderbolt 0000:71:00.0: 1:1: link maximum bandwidth 36000=
/36000 Mb/s
[  131.273933] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02200 AUX -> (ret=3D 16) 14 14 c4 81 01 00 01 c1 02 02 06 00 =
00 00 84 00
[  131.274055] thunderbolt 0000:71:00.0: 0:10 <-> 1:13 (DP): consumed band=
width 0/17280 Mb/s
[  131.274059] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): available ba=
ndwidth 36000/18720 Mb/s
[  131.274531] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02210 AUX -> (ret=3D  1) 0a
[  131.274641] thunderbolt 0000:71:00.0: 0:8: scaled bandwidth 2198/2198, =
scale 0
[  131.275019] thunderbolt 0000:71:00.0: 0:8 <-> 1:16 (USB3): increased ba=
ndwidth allocation to 9000/9000 Mb/s
[  131.275023] thunderbolt 0000:71:00.0: bandwidth consumption changed, re=
-calculating estimated bandwidth
[  131.275025] thunderbolt 0000:71:00.0: re-calculating bandwidth estimati=
on for group 1
[  131.275094] thunderbolt 0000:71:00.0: bandwidth estimation for group 1 =
done
[  131.275097] thunderbolt 0000:71:00.0: bandwidth re-calculation done
[  131.275127] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02214 AUX -> (ret=3D  1) 00
[  131.275861] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00500 AUX -> (ret=3D  9) 00 00 00 00 00 00 00 00 00
[  131.276451] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00000 AUX -> (ret=3D  1) 12
[  131.277047] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00021 AUX -> (ret=3D  1) 00
[  131.277052] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: MST_Support: no
[  131.277649] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  1) 42
[  131.278378] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00400 AUX -> (ret=3D  9) 00 0c e7 00 0c e7 00 00 00
[  131.279010] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00409 AUX -> (ret=3D  3) 00 00 00
[  131.279606] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00090 AUX -> (ret=3D  1) bf
[  131.280465] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00060 AUX -> (ret=3D 16) 01 21 03 7f 3b 07 01 00 80 0f 0e 11 =
08 00 21 04
[  131.280470] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: FEC_Sink_Support: yes
[  131.280473] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Basic_Sink_Support: yes
[  131.280477] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] retrieve_link_=
cap: DSC_Passthrough_Sink_Support: no
[  131.281072] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00317 AUX -> (ret=3D  1) 00
[  131.281665] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00703 AUX -> (ret=3D  1) 00
[  131.282277] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0221c AUX -> (ret=3D  2) 00 00
[  131.282868] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b0 AUX -> (ret=3D  1) 00
[  131.283465] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b1 AUX -> (ret=3D  1) 00
[  131.284058] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b2 AUX -> (ret=3D  1) 00
[  131.284647] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b3 AUX -> (ret=3D  1) 00
[  131.285240] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b4 AUX -> (ret=3D  1) 00
[  131.285837] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b5 AUX -> (ret=3D  1) 00
[  131.286433] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x000b6 AUX -> (ret=3D  1) 00
[  131.286745] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe000d AUX -> (ret=3D  3) 01 00 00
[  131.286750] amdgpu 0000:72:00.0: [drm:dpcd_get_tunneling_device_data] d=
pcd_get_tunneling_device_data: Link[3]  DP tunneling support  (RouterId=3D=
0  AdapterId=3D0)  DPIA_BW_Alloc_support=3D0 CM_BW_Alloc_support=3D0=20
[  131.287088] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xe001b AUX -> (ret=3D  5) 00 00 00 00 00
[  131.287680] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02217 AUX -> (ret=3D  1) 00
[  131.287684] amdgpu 0000:72:00.0: [drm:retrieve_link_cap] Rx Caps:=20
[  131.318921] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  131.318929] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  131.318936] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  131.318942] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  131.318948] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  131.318954] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  131.318968] [drm:drm_edid_to_sad] Found 1 Short Audio Descriptors
[  131.318972] [drm:drm_edid_to_speaker_allocation] Found 3 Speaker Alloca=
tion Data Blocks
[  131.319569] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00218 AUX -> (ret=3D  1) 00
[  131.320198] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x6921d AUX -> (ret=3D  3) 02 00 03
[  131.320787] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x68028 AUX -> (ret=3D  1) 03
[  131.320790] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 0]=20
[  131.320794] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 1]=20
[  131.320797] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] DELL =
U3225QE: [Block 2]=20
[  131.320800] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: manufacturer_id =3D AC10, product_id =3D 4376, seri=
al_number =3D 3032384C, manufacture_week =3D 18, manufacture_year =3D 29, =
display_name =3D DELL U3225QE, speaker_flag =3D 1, audio_mode_count =3D 1
[  131.320805] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] detec=
t_link_and_local_sink: mode number =3D 0, format_code =3D 1, channel_count=
 =3D 2, sample_rate =3D 127, sample_size =3D 7
[  131.320808] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D3, dc_sink_in=3D00000000055ef9b7 is now Connected prev_sink=3D000000006=
37e96f7 edid same=3D1
[  131.322305] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  131.322309] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  131.325522] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  131.350872] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  131.351475] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  131.351479] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  131.352073] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  131.352077] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  131.352382] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  131.352995] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  131.353597] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  131.354199] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  131.357089] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  131.357398] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  131.357718] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  131.358038] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  131.362705] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  131.392548] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  131.395876] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  131.412956] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  131.415029] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  131.431729] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  131.432049] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  131.452714] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  131.452727] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  131.454813] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 03
[  131.455411] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  131.455419] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  131.455881] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D3 is_local_sink_detect_success=3D1 pre_link_type=3D1 link_type=3D1
[  131.455888] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D3: Old sink=3D0000000000000000 New sink=3D00=
000000055ef9b7
[  131.455900] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  131.455908] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  131.455915] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  131.455921] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  131.455927] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  131.455933] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  131.456546] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x03000 AUX -> (ret=3D  1) 00
[  131.456551] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  131.456555] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  131.456559] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  131.456563] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  131.456568] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  131.456572] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  131.456577] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  131.456581] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  131.456584] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  131.456588] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] Panel type: 1
[  131.456608] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  131.456620] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(4) dpia(0) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  131.456623] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D4, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  131.456628] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D4 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  131.456632] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D4: dc_sink didn't change.
[  131.456642] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  131.456653] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(5) dpia(1) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  131.456656] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D5, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  131.456660] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D5 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  131.456663] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D5: dc_sink didn't change.
[  131.456674] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  131.456685] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(6) dpia(2) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  131.456688] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D6, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  131.456691] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D6 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  131.456695] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D6: dc_sink didn't change.
[  131.456706] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  131.456716] amdgpu 0000:72:00.0: [drm:dpia_query_hpd_status] dpia_query=
_hpd_status: for link(7) dpia(3) success, current_hpd_status(0) new_hpd_st=
atus(0)
[  131.456720] amdgpu 0000:72:00.0: [drm:detect_link_and_local_sink] link=
=3D7, dc_sink_in=3D0000000000000000 is now Disconnected prev_sink=3D000000=
0000000000 edid same=3D0
[  131.456723] amdgpu 0000:72:00.0: [drm:link_detect] link_detect: link_in=
dex=3D7 is_local_sink_detect_success=3D1 pre_link_type=3D0 link_type=3D0
[  131.456726] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_connector_after_=
detect] DCHPD: connector_id=3D7: dc_sink didn't change.
[  131.456806] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.456823] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.456920] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.456926] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  131.456948] [drm:amdgpu_dm_atomic_check] 8b/10b encoding format on mst_=
state 0x00000000c94a250f
[  131.456983] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.456986] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.456988] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.456996] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.456998] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.457001] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.457003] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.457006] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.457008] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.457016] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams: 1 streams
[  131.457020] amdgpu 0000:72:00.0: [drm:dc_stream_log] core_stream 0x0000=
000021543f9b: src: 0, 0, 3840, 2160; dst: 0, 0, 3840, 2160, colorSpace:1
[  131.457024] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	pix_clk_khz: 5332=
50, h_total: 4000, v_total: 2222, pixel_encoding:RGB, color_depth:10-bpc
[  131.457027] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	link: 3
[  131.457030] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	dsc: 0, mst_pbn: =
0
[  131.457032] amdgpu 0000:72:00.0: [drm:dc_stream_log] 	signal: 20 dispna=
me: DELL U3225QE manufacturer_id: 0xac10 product_id: 0x4376
[  131.457129] amdgpu 0000:72:00.0: [drm:link_enc_cfg_link_encs_assign] li=
nk_enc_cfg_link_encs_assign: NEW PHY(2) - enc_id(4)
[  131.457145] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 0 segments
[  131.457151] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET1 =
to 0 segments
[  131.457155] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET2 =
to 0 segments
[  131.457159] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET3 =
to 0 segments
[  131.457187] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 0
[  131.457191] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 0
[  131.457208] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 1
[  131.457211] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 1
[  131.457228] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 2
[  131.457231] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 2
[  131.457248] amdgpu 0000:72:00.0: [drm:dcn10_plane_atomic_power_down] Po=
wer gated front end 3
[  131.457251] amdgpu 0000:72:00.0: [drm:dcn10_init_pipes] Power down fron=
t end 3
[  131.457883] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(0)
[  131.457888] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(2)
[  131.457894] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(3)
[  131.458498] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 02
[  131.458502] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_disable_output=
] dcn31_link_encoder_disable_output: enc_id(4)
[  131.483086] amdgpu 0000:72:00.0: [drm:link_enc_cfg_set_transient_mode] =
link_enc_cfg_set_transient_mode: current_state(000000007525cc55) mode(1)
[  131.498755] amdgpu 0000:72:00.0: [drm:link_set_dpms_on_pre_enable_link]=
 link_set_dpms_on_pre_enable_link pipe_ctx dispname=3DDELL U3225QE signal=
=3D20 link=3D3 sink_count=3D0
[  131.499477] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00300 AUX -> (ret=3D  3) 00 00 1a
[  131.500218] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00303 AUX <- (ret=3D  9) bf 15 00 00 00 00 17 00 00
[  131.500816] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00340 AUX <- (ret=3D  1) 50
[  131.504101] amdgpu 0000:72:00.0: [drm:dcn31_link_encoder_enable_dp_outp=
ut] dcn31_link_encoder_enable_dp_output: enc_id(4)
[  131.506116] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00600 AUX <- (ret=3D  1) 01
[  131.506718] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0010a AUX -> (ret=3D  1) 00
[  131.506721] amdgpu 0000:72:00.0: [drm:dp_set_panel_mode] 3 eDP panel mo=
de supported: 0, enabled: 0
[  131.507324] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  131.507328] amdgpu 0000:72:00.0: [drm:dp_decide_8b_10b_lttpr_mode] chos=
e LTTPR_MODE_NON_TRANSPARENT by default due to VBIOS not set DCE_INFO_CAPS=
_LTTPR_SUPPORT_ENABLE set to 1.
[  131.507930] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x0000e AUX -> (ret=3D  1) 84
[  131.507934] amdgpu 0000:72:00.0: [drm:dp_perform_link_training] lttpr_m=
ode_override chose LTTPR_MODE =3D 2
[  131.508239] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  131.508851] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0xf0003 AUX <- (ret=3D  1) 55
[  131.509453] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00120 AUX <- (ret=3D  1) 01
[  131.510056] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00108 AUX <- (ret=3D  1) 01
[  131.512942] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 10
[  131.513258] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00101 AUX <- (ret=3D  1) 84
[  131.513573] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 06
[  131.513888] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00100 AUX <- (ret=3D  1) 14
[  131.518572] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 21 00 00 00 00
[  131.548520] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 11 11 80 00 00 00
[  131.551868] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  5) 07 00 00 00 00
[  131.569078] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 55 55 81 00 00 00
[  131.571156] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00103 AUX <- (ret=3D  4) 00 00 00 00
[  131.587759] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00202 AUX -> (ret=3D  6) 77 77 01 00 00 00
[  131.588082] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00102 AUX <- (ret=3D  1) 00
[  131.602715] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00200 AUX -> (ret=3D  6) 42 00 77 77 01 03
[  131.602729] amdgpu 0000:72:00.0: [drm:dp_log_training_result] HBR2x4 pa=
ss VS=3D2, PE=3D0, DS=3D0.5% 30KHz
[  131.602745] amdgpu 0000:72:00.0: [drm:enc2_fec_set_enable] Enabling FEC=
 at link encoder inst 1
[  131.603228] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX -> (ret=3D  1) 00
[  131.603528] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x00107 AUX <- (ret=3D  1) 80
[  131.603533] [drm:update_config] [HDCP_DM] display 3, CP 0, type 0
[  131.603539] [drm:reset_authentication] [Link 0] > HDCP_INITIALIZED
[  131.604517] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  131.604524] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  131.604530] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  131.604532] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |         sli=
ce0  stream0|
[  131.604536] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPG0----OPP0=
=2D---OTG0----|
[  131.604539] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  131.604567] amdgpu 0000:72:00.0: [drm:dc_commit_state_no_check] {3840x2=
160, 4000x2222@533250Khz}
[  131.606405] amdgpu 0000:72:00.0: [drm:dc_commit_streams] dc_commit_stre=
ams Finished.
[  131.606414] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 0 ----------
[  131.606420] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 0 connect_status: 2 dpms: 3
[  131.606425] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.606429] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 1 ----------
[  131.606433] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 1 connect_status: 2 dpms: 3
[  131.606437] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.606441] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 2 ----------
[  131.606445] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 2 connect_status: 2 dpms: 3
[  131.606449] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.606453] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  131.606457] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  131.606461] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.606465] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  131.606469] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 0 a: 0 m: 0 a-chg: 0 c-chg: 0
[  131.606473] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  131.606478] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 4 ----------
[  131.606481] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 4 connect_status: 2 dpms: 3
[  131.606486] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.606490] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 5 ----------
[  131.606493] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 5 connect_status: 2 dpms: 3
[  131.606498] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.606502] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 6 ----------
[  131.606505] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 6 connect_status: 2 dpms: 3
[  131.606509] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.606513] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 7 ----------
[  131.606517] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 7 connect_status: 2 dpms: 3
[  131.606521] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.618184] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]     pipe topology update
[  131.618199] amdgpu 0000:72:00.0: [drm:resource_log_pipe_topology_update=
]   ________________________
[  131.618204] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  | plane0  sli=
ce0  stream0|
[  131.618209] amdgpu 0000:72:00.0: [drm:resource_log_pipe]  |DPP0----OPP0=
=2D---OTG0----|
[  131.618214] amdgpu 0000:72:00.0: [drm:dcn20_program_front_end_for_ctx] =
 |________________________|
[  131.618744] amdgpu 0000:72:00.0: [drm:dcn20_enable_plane] Un-gated fron=
t end for pipe 0
[  131.618758] amdgpu 0000:72:00.0: [drm:dcn31_program_det_size] Set DET0 =
to 3 segments
[  131.633233] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: -1
[  131.633238] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_eld_notify] Notif=
y ELD: 0
[  131.633269] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[0]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  131.633274] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[1]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  131.633277] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[2]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  131.633280] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[3]: local_sink=3D00000000055ef9b7 type=3D1 sink_signal=3D32 sink_=
count=3D0 edid_name=3DDELL U3225QE mst_capable=3D0 mst_alloc_streams=3D0
[  131.633284] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[4]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  131.633287] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[5]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  131.633289] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[6]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  131.633292] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[7]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  131.633295] amdgpu 0000:72:00.0: [drm:amdgpu_dm_dump_links_and_sinks] L=
INK_DUMP[8]: local_sink=3D0000000000000000 type=3D0 sink_signal=3D0 sink_c=
ount=3D0 edid_name=3Dn/a mst_capable=3D0 mst_alloc_streams=3D0
[  131.633298] amdgpu 0000:72:00.0: [drm:amdgpu_dm_irq_resume_late] DM_IRQ=
: resume
[  131.633314] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  131.633341] amdgpu 0000:72:00.0: ring gfx_0.0.0 uses VM inv eng 0 on hu=
b 0
[  131.633344] amdgpu 0000:72:00.0: ring gfx_0.1.0 uses VM inv eng 1 on hu=
b 0
[  131.633345] amdgpu 0000:72:00.0: ring comp_1.0.0 uses VM inv eng 4 on h=
ub 0
[  131.633347] amdgpu 0000:72:00.0: ring comp_1.1.0 uses VM inv eng 6 on h=
ub 0
[  131.633348] amdgpu 0000:72:00.0: ring comp_1.2.0 uses VM inv eng 7 on h=
ub 0
[  131.633350] amdgpu 0000:72:00.0: ring comp_1.3.0 uses VM inv eng 8 on h=
ub 0
[  131.633351] amdgpu 0000:72:00.0: ring comp_1.0.1 uses VM inv eng 9 on h=
ub 0
[  131.633353] amdgpu 0000:72:00.0: ring comp_1.1.1 uses VM inv eng 10 on =
hub 0
[  131.633354] amdgpu 0000:72:00.0: ring comp_1.2.1 uses VM inv eng 11 on =
hub 0
[  131.633356] amdgpu 0000:72:00.0: ring comp_1.3.1 uses VM inv eng 12 on =
hub 0
[  131.633357] amdgpu 0000:72:00.0: ring sdma0 uses VM inv eng 13 on hub 0
[  131.633359] amdgpu 0000:72:00.0: ring vcn_unified_0 uses VM inv eng 0 o=
n hub 8
[  131.633361] amdgpu 0000:72:00.0: ring jpeg_dec uses VM inv eng 1 on hub=
 8
[  131.633363] amdgpu 0000:72:00.0: ring mes_kiq_3.1.0 uses VM inv eng 14 =
on hub 0
[  131.635719] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  131.635796] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.635801] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.635804] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.635811] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.635815] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.635818] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.635821] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.635824] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.635827] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.635849] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  131.635853] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  131.635857] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.635861] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  131.635864] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 1 a-chg: 1 c-chg: 1
[  131.635868] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  131.635876] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_state_o=
n_stream] VRR packet update: crtc=3D411 enabled=3D0 state=3D2
[  131.686999] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] fbdev: ret=
=3D0
[  131.687007] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  131.687012] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  131.687020] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  131.717100] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  131.717114] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  131.717119] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  131.717123] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  131.717128] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  131.717132] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  131.717367] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  131.717375] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  131.717382] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  131.717388] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  131.717394] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  131.717400] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  131.717410] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  131.717416] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  131.717421] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  131.717467] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.717488] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.717608] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.717622] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.717626] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.717731] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.717745] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.717749] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.717856] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.717871] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.717875] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.717974] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.717986] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.717990] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.718088] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718101] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.718104] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.718185] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718194] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.718197] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.718326] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718335] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.718414] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718423] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.718503] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718512] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.718591] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718600] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.718679] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718688] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.718773] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718783] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  131.718869] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718879] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  131.718964] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.718974] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  131.719044] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719052] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719118] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719126] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719206] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719217] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719279] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719285] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719341] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719347] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719405] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719412] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719479] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719486] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719552] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719559] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719626] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719633] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719699] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719706] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719772] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719779] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.719850] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719861] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  131.719940] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.719951] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  131.720025] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720036] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  131.720111] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720122] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  131.720196] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720207] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  131.720281] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720292] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  131.720367] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720378] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  131.720437] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720443] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  131.720499] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720505] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  131.720562] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720568] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  131.720638] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720648] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  131.720722] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720733] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  131.720806] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720816] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  131.720890] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720901] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  131.720961] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.720968] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  131.721023] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.721029] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  131.721083] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.721089] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  131.721158] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.721169] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  131.721228] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.721233] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  131.721288] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.721294] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  131.721348] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.721354] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  131.721422] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.721433] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  131.721496] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  131.721500] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  131.721504] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  131.721508] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  131.721511] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  131.721515] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  131.721518] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  131.721522] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  131.721525] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  131.721528] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  131.721532] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  131.721535] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  131.721539] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  131.721542] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  131.721546] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  131.721549] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  131.721553] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  131.721556] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  131.721559] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  131.721563] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  131.721566] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  131.721570] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  131.721573] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  131.721577] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  131.721580] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  131.721584] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  131.721587] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  131.721590] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  131.721594] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  131.721597] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  131.721601] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  131.721604] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  131.721608] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  131.721611] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  131.721615] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  131.721618] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  131.721622] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  131.721625] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  131.721628] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  131.721632] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  131.721635] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  131.721639] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  131.721642] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  131.721646] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  131.721649] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  131.721652] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  131.721656] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  131.721659] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  131.721663] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  131.721667] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  131.721670] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  131.721673] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  131.721676] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  131.721680] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  131.721683] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  131.721686] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  131.721689] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  131.721692] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  131.721698] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  131.721700] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  131.721703] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  131.721706] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  131.721709] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  131.721712] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  131.721715] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  131.721720] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  131.721725] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  131.721729] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  131.721733] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  131.721805] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  131.721876] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.721881] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.721883] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.721890] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.721893] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.721895] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.721897] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.721900] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.721902] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.721925] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  131.721929] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  131.721932] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.721935] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  131.721937] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  131.721940] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  131.750178] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  131.750189] amdgpu 0000:72:00.0: [drm:drm_client_dev_resume] kfd: ret=
=3D0
[  131.750195] amdgpu 0000:72:00.0: [drm:drm_sysfs_hotplug_event] generati=
ng hotplug event
[  131.768286] amdgpu 0000:72:00.0: [drm:drm_fb_helper_hotplug_event]=20
[  131.768298] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe]=20
[  131.768309] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1]
[  131.800250] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:431:HDMI-A-1] disconnected
[  131.800266] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2]
[  131.800272] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:441:HDMI-A-2] disconnected
[  131.800276] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1]
[  131.800280] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:448:DP-1] disconnected
[  131.800284] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2]
[  131.800520] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Supported Monitor Refresh rate range is 48 Hz - 120 Hz
[  131.800528] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] CEA VCDB 0xea
[  131.800535] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] DisplayID extension version 0x12, primary use 0x03
[  131.800541] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] Assigning EDID-1.4 digital sink color depth as 10 bpc.
[  131.800547] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD monitor DELL U3225QE
[  131.800553] amdgpu 0000:72:00.0: [drm:update_display_info] [CONNECTOR:4=
56:DP-2] ELD size 36, SAD count 1
[  131.800563] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: enter signal=3D32 hdmi_vrr=3D0 mrange[48-120] hdmi.vrr_cap[sup=3D0 min=
=3D0 max=3D0]
[  131.800570] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: amd_vsdb fs_sup=3D0 min=3D0 max=3D0 fs_capable=3D1
[  131.800574] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_freesync_caps] V=
RR: caps result: freesync_capable=3D1 min_vfreq=3D48 max_vfreq=3D120
[  131.800620] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.800641] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.800761] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.800776] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.800780] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.800886] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.800900] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.800905] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.800990] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801001] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.801003] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.801079] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801088] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.801090] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.801165] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801174] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.801177] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.801251] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801260] amdgpu 0000:72:00.0: [drm:create_stream_for_sink] apply_dsc=
_policy_for_stream: SST_DSC [DP-2] DSC is selected from SST RX
[  131.801263] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.801338] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801347] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.801417] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801426] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.801496] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801505] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.801574] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801583] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.801652] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801660] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:3840  height:2160
[  131.801735] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801746] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  131.801821] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801832] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:2560  height:1440
[  131.801922] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.801934] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1200
[  131.802001] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802009] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802079] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802086] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802161] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802172] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802232] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802238] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802294] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802301] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802358] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802365] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802431] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802438] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802505] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802511] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802578] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802585] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802651] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802658] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802715] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802722] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1920  height:1080
[  131.802791] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802802] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:1200
[  131.802875] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802886] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1680  height:1050
[  131.802960] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.802971] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1600  height:900
[  131.803051] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803062] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  131.803136] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803147] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:1024
[  131.803220] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803230] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:800
[  131.803304] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803315] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1152  height:864
[  131.803374] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803380] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  131.803434] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803440] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  131.803496] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803502] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1280  height:720
[  131.803571] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803582] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  131.803655] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803666] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:1024  height:768
[  131.803738] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803749] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  131.803822] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803833] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:800  height:600
[  131.803894] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803900] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:576
[  131.803954] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.803960] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  131.804014] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.804020] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:480
[  131.804089] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.804100] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  131.804158] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.804164] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  131.804217] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.804223] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  131.804277] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.804282] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:640  height:480
[  131.804351] amdgpu 0000:72:00.0: [drm:amdgpu_dm_create_validate_stream_=
for_sink] Trying RGB with 10 bpc (encoding_mask=3D0x6 bpc_mask=3D0x540 req=
uested_bpc=3D16 drm max_bpc)
[  131.804362] amdgpu 0000:72:00.0: [drm:amdgpu_dm_update_stream_scaling_s=
ettings] Destination Rectangle x:0  y:0  width:720  height:400
[  131.804424] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:456:DP-2] probed modes:
[  131.804427] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 533250 3840 3888 3920 4000 2160 2163 =
2168 2222 0x48 0x9
[  131.804431] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1188000 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  131.804435] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1186813 3840 4016 4104 4400 2160 216=
8 2178 2250 0x40 0x5
[  131.804439] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 120 1097750 3840 3888 3920 4000 2160 216=
3 2168 2287 0x40 0x9
[  131.804442] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 594000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  131.804446] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 60 593407 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  131.804449] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 50 594000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  131.804452] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 297000 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  131.804456] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 30 296703 3840 4016 4104 4400 2160 2168 =
2178 2250 0x40 0x5
[  131.804459] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 25 297000 3840 4896 4984 5280 2160 2168 =
2178 2250 0x40 0x5
[  131.804463] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 297000 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  131.804466] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "3840x2160": 24 296703 3840 5116 5204 5500 2160 2168 =
2178 2250 0x40 0x5
[  131.804469] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 120 497750 2560 2608 2640 2720 1440 1443=
 1448 1525 0x40 0x9
[  131.804473] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "2560x1440": 60 241500 2560 2608 2640 2720 1440 1443 =
1448 1481 0x40 0x9
[  131.804476] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1200": 60 193250 1920 2056 2256 2592 1200 1203 =
1209 1245 0x40 0x6
[  131.804480] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 297000 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  131.804483] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 120 296703 1920 2008 2052 2200 1080 1084=
 1089 1125 0x40 0x5
[  131.804487] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0xa
[  131.804490] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148500 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  131.804494] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 60 148352 1920 2008 2052 2200 1080 1084 =
1089 1125 0x40 0x5
[  131.804497] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 50 148500 1920 2448 2492 2640 1080 1084 =
1089 1125 0x40 0x5
[  131.804500] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74250 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  131.804504] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 30 74176 1920 2008 2052 2200 1080 1084 1=
089 1125 0x40 0x5
[  131.804507] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 25 74250 1920 2448 2492 2640 1080 1084 1=
089 1125 0x40 0x5
[  131.804511] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74250 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  131.804514] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1920x1080": 24 74176 1920 2558 2602 2750 1080 1084 1=
089 1125 0x40 0x5
[  131.804518] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x1200": 60 162000 1600 1664 1856 2160 1200 1201 =
1204 1250 0x40 0x5
[  131.804521] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1680x1050": 60 146250 1680 1784 1960 2240 1050 1053 =
1059 1089 0x40 0x6
[  131.804524] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1600x900": 60 108000 1600 1624 1704 1800 900 901 904=
 1000 0x40 0x5
[  131.804528] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 75 135000 1280 1296 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  131.804531] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x1024": 60 108000 1280 1328 1440 1688 1024 1025 =
1028 1066 0x40 0x5
[  131.804535] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x800": 60 83500 1280 1352 1480 1680 800 803 809 =
831 0x40 0x6
[  131.804538] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1152x864": 75 108000 1152 1216 1344 1600 864 865 868=
 900 0x40 0x5
[  131.804542] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74250 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  131.804545] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 60 74176 1280 1390 1430 1650 720 725 730 =
750 0x40 0x5
[  131.804549] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1280x720": 50 74250 1280 1720 1760 1980 720 725 730 =
750 0x40 0x5
[  131.804552] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 75 78750 1024 1040 1136 1312 768 769 772 =
800 0x40 0x5
[  131.804555] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "1024x768": 60 65000 1024 1048 1184 1344 768 771 777 =
806 0x40 0xa
[  131.804559] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 75 49500 800 816 896 1056 600 601 604 625 =
0x40 0x5
[  131.804562] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "800x600": 60 40000 800 840 968 1056 600 601 605 628 =
0x40 0x5
[  131.804566] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x576": 50 27000 720 732 796 864 576 581 586 625 0=
x40 0xa
[  131.804569] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27027 720 736 798 858 480 489 495 525 0=
x40 0xa
[  131.804573] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x480": 60 27000 720 736 798 858 480 489 495 525 0=
x40 0xa
[  131.804576] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 75 31500 640 656 720 840 480 481 484 500 0=
x40 0xa
[  131.804579] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25200 640 656 752 800 480 490 492 525 0=
x40 0xa
[  131.804583] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  131.804586] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "640x480": 60 25175 640 656 752 800 480 490 492 525 0=
x40 0xa
[  131.804590] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] Probed mode: "720x400": 70 28320 720 738 846 900 400 412 414 449 0=
x40 0x6
[  131.804593] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3]
[  131.804596] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:463:DP-3] disconnected
[  131.804600] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4]
[  131.804603] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:470:DP-4] disconnected
[  131.804606] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5]
[  131.804608] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:477:DP-5] disconnected
[  131.804611] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6]
[  131.804614] amdgpu 0000:72:00.0: [drm:drm_helper_probe_single_connector=
_modes] [CONNECTOR:484:DP-6] disconnected
[  131.804617] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:431:HDMI-A-1] enabled? no
[  131.804621] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:441:HDMI-A-2] enabled? no
[  131.804624] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:448:DP-1] enabled? no
[  131.804627] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] enabled? yes
[  131.804630] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:463:DP-3] enabled? no
[  131.804632] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:470:DP-4] enabled? no
[  131.804635] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:477:DP-5] enabled? no
[  131.804638] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:484:DP-6] enabled? no
[  131.804642] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] Not usi=
ng firmware configuration
[  131.804647] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CONNEC=
TOR:456:DP-2] found preferred mode: 3840x2160
[  131.804650] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] picking=
 CRTCs for 3840x2160 config
[  131.804654] amdgpu 0000:72:00.0: [drm:drm_client_modeset_probe] [CRTC:4=
11:crtc-0] desired mode 3840x2160 set (0,0)
[  131.804696] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  131.804742] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.804746] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.804748] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.804753] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.804755] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.804758] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.804760] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.804762] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.804765] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  131.804784] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  131.804787] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  131.804790] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  131.804793] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  131.804796] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  131.804799] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  131.833579] amdgpu 0000:72:00.0: [drm:drm_client_hotplug] fbdev: ret=3D=
0
[  133.507888] amdgpu 0000:72:00.0: [drm:dp_handle_hpd_rx_irq] dp_handle_h=
pd_rx_irq: Got short pulse HPD on link 3
[  133.508723] amdgpu 0000:72:00.0: [drm:drm_dp_dump_access] AMDGPU DM aux=
 hw bus 3: 0x02002 AUX -> (ret=3D 14) 42 00 00 02 00 00 00 00 00 00 77 77 =
01 01
[  133.652092] [drm:mod_hdcp_process_event] [Link 0] > HDCP_CP_NOT_DESIRED
[  133.652106] [drm:event_property_validate] [HDCP_DM] disp 3, connector->=
CP 0, (query, work): (0, 0)
[  136.750075] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D0 ret=3D36 en=3D1
[  136.750088] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D1 ret=3D0 en=3D0
[  136.750094] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D2 ret=3D0 en=3D0
[  136.750099] amdgpu 0000:72:00.0: [drm:amdgpu_dm_audio_component_get_eld=
] Get ELD : idx=3D3 ret=3D0 en=3D0
[  136.755432] PM: resume devices took 6.290 seconds
[  136.755864] OOM killer enabled.
[  136.755865] Restarting tasks: Starting
[  136.756177] Restarting tasks: Done
[  136.756187] efivarfs: resyncing variable state
[  136.756196] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  136.756679] xhci_hcd 0000:70:00.0: bad transfer trb length 4 in event t=
rb
[  136.759200] efivarfs: finished resyncing variable state
[  136.777794] PM: suspend exit
[  136.800346] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  136.800430] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.800436] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.800441] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.800447] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.800451] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.800455] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.800459] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.800463] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.800467] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.800490] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  136.800496] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  136.800501] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  136.800506] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  136.800510] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  136.800515] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  136.832250] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x tail    0x2d000
[  136.832275] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x head    0x2d004
[  136.832293] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x ringbuf 0x3d000
[  136.832311] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] i2x rsize   0x400
[  136.832329] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i tail    0x2c000
[  136.832346] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i head    0x2c004
[  136.832364] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i ringbuf 0x3c000
[  136.832381] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i rsize   0x400
[  136.832398] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] x2i chann index 0xe
[  136.832416] amdxdna 0000:73:00.1: [drm:aie_dump_mgmt_chann_debug [amdxd=
na]] mailbox protocol major 0x5
[  136.832433] amdxdna 0000:73:00.1: [drm:aie2_get_mgmt_chann_info [amdxdn=
a]] mailbox protocol minor 0x8
[  136.832815] amdxdna 0000:73:00.1: [drm:aie2_update_prop_time_quota [amd=
xdna]] update time quota not support, skipped
[  136.833672] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  136.840645] amdgpu 0000:72:00.0: [drm:amdgpu_dm_get_freesync_config_for=
_crtc] VRR: cfg vrr_enabled=3D0 vrr_supported=3D1 fs_capable=3D1 vrefresh=
=3D60 min=3D48 max=3D120 state=3D2
[  136.840705] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.840710] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.840713] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.840717] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.840720] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.840722] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.840725] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.840728] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.840730] [drm:amdgpu_dm_plane_helper_prepare_fb] No FB bound
[  136.840785] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] -------------- i : 3 ----------
[  136.840789] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] connector->index: 3 connect_status: 1 dpms: 0
[  136.840792] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] state protection old: 0 new: 0
[  136.840795] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] [HD=
CP_DM] pipe_ctx dispname=3DDELL U3225QE
[  136.840798] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] old=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  136.840802] amdgpu 0000:72:00.0: [drm:amdgpu_dm_atomic_commit_tail] NEW=
 crtc en: 1 a: 1 m: 0 a-chg: 0 c-chg: 0
[  136.866978] amdgpu 0000:72:00.0: [drm:drm_client_dev_restore] fbdev: re=
t=3D0
[  136.871845] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 960, H clock 1800
[  136.872169] amdxdna 0000:73:00.1: [drm:aie2_query_aie_version [amdxdna]=
] Query AIE version - major: 1 minor: 1 completed
[  136.872304] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10c488000 size 0x2000
[  136.872337] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10c48a000 size 0x2000
[  136.872358] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10c48c000 size 0x2000
[  136.872378] amdxdna 0000:73:00.1: [drm:aie2_register_asyn_event_msg [am=
dxdna]] Register addr 0x10c48e000 size 0x2000
[  136.872397] amdxdna 0000:73:00.1: [drm:aie2_error_async_events_alloc [a=
mdxdna]] Async event count 4, buf total size 0x8000
[  136.872416] amdxdna 0000:73:00.1: [drm:amdxdna_pm_resume [amdxdna]] Res=
ume done ret 0
[  142.212279] amdxdna 0000:73:00.1: [drm:aie2_hw_stop [amdxdna]] Firmware=
 suspended
[  142.272032] amdxdna 0000:73:00.1: [drm:npu1_set_dpm [amdxdna]] MP-NPU c=
lock 400, H clock 800
[  142.292055] amdxdna 0000:73:00.1: [drm:amdxdna_pm_suspend [amdxdna]] Su=
spend done ret 0
[  147.004693] r8169 0000:05:00.0 enp5s0: Link is Down
[  149.402152] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  149.402175] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  159.958991] r8169 0000:05:00.0 enp5s0: Link is Down
[  162.366900] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  162.366927] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  172.955107] r8169 0000:05:00.0 enp5s0: Link is Down
[  175.341860] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  175.341884] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  182.616807] r8169 0000:05:00.0 enp5s0: Link is Down
[  185.014195] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  185.014218] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  195.487083] r8169 0000:05:00.0 enp5s0: Link is Down
[  197.863666] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  197.863691] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  205.683546] r8169 0000:05:00.0 enp5s0: Link is Down
[  208.059999] Realtek Internal NBASE-T PHY r8169-0-500:00: Downshift occu=
rred from negotiated speed 1Gbps to actual speed 100Mbps, check cabling!
[  208.060023] r8169 0000:05:00.0 enp5s0: Link is Up - 100Mbps/Full - flow=
 control off
[  218.983795] r8169 0000:05:00.0 enp5s0: Link is Down

--nextPartbO8u4rJJRHiGxwpdarZOMw--



